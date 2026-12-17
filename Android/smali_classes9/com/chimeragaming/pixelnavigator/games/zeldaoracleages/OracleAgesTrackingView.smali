.class public final Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;
.super Landroid/view/View;
.source "OracleAgesTrackingView.java"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;,
        Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;,
        Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonAtlas;,
        Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonFloor;,
        Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$TileChange;,
        Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;,
        Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Chest;,
        Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Heart;,
        Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Portal;,
        Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$EnemyPreview;,
        Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ActorMemory;,
        Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ProjectedActor;,
        Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;,
        Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Placement;,
        Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$SeedTree;
    }
.end annotation


# static fields
.field private static final PACKAGE:Ljava/lang/String; = "games/zelda_oracle_of_ages/maps/oracle_of_ages_maps_usa.zip"


# instance fields
.field private volatile active:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;

.field private cameraAnimating:Z

.field private cameraFrameTime:J

.field private current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

.field private detected:Z

.field private dungeonFit:Z

.field private embedded:Z

.field private followAfterMovement:Z

.field private following:Z

.field private final gestures:Landroid/view/GestureDetector;

.field private itemPopupExpires:J

.field private itemPopupIcon:Landroid/graphics/Bitmap;

.field private itemPopupName:Ljava/lang/String;

.field private manualZoom:Z

.field private mapOnly:Z

.field private message:Ljava/lang/String;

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

    .line 41
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 21
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    .line 28
    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->following:Z

    .line 35
    const-string v0, "Waiting for Oracle of Ages"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->message:Ljava/lang/String;

    .line 41
    const/4 v0, 0x7

    const/16 v2, 0x11

    const/4 v3, 0x2

    invoke-static {v3, v0, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->setBackgroundColor(I)V

    .line 42
    const-string v0, "pixelnavigator_settings"

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->preferences:Landroid/content/SharedPreferences;

    .line 43
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->preferences:Landroid/content/SharedPreferences;

    const-string v2, "map_only.zelda_oracle_of_ages"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->mapOnly:Z

    .line 44
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->preferences:Landroid/content/SharedPreferences;

    const-string v1, "oracle_ages.room_zoom"

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->roomZoom:F

    .line 45
    new-instance v0, Landroid/view/ScaleGestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$1;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    .line 64
    new-instance v0, Landroid/view/GestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$2;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$2;-><init>(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->gestures:Landroid/view/GestureDetector;

    .line 77
    return-void
.end method

.method static synthetic access$000(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;)F
    .locals 0

    .line 19
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->scale()F

    move-result p0

    return p0
.end method

.method static synthetic access$100(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;)Z
    .locals 0

    .line 19
    iget-boolean p0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->dungeonFit:Z

    return p0
.end method

.method static synthetic access$1002(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;Z)Z
    .locals 0

    .line 19
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->followAfterMovement:Z

    return p1
.end method

.method static synthetic access$102(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;Z)Z
    .locals 0

    .line 19
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->dungeonFit:Z

    return p1
.end method

.method static synthetic access$1102(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;Z)Z
    .locals 0

    .line 19
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->cameraAnimating:Z

    return p1
.end method

.method static synthetic access$1200(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;)Z
    .locals 0

    .line 19
    iget-boolean p0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->mapOnly:Z

    return p0
.end method

.method static synthetic access$1300(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;FF)Z
    .locals 0

    .line 19
    invoke-direct {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->showItemAt(FF)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1400(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;)Landroid/view/ScaleGestureDetector;
    .locals 0

    .line 19
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    return-object p0
.end method

.method static synthetic access$1500(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;)V
    .locals 0

    .line 19
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->center()V

    return-void
.end method

.method static synthetic access$200(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;)F
    .locals 0

    .line 19
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->mapTop()F

    move-result p0

    return p0
.end method

.method static synthetic access$300(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;)F
    .locals 0

    .line 19
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->roomZoom:F

    return p0
.end method

.method static synthetic access$302(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;F)F
    .locals 0

    .line 19
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->roomZoom:F

    return p1
.end method

.method static synthetic access$400(FFF)F
    .locals 0

    .line 19
    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->clamp(FFF)F

    move-result p0

    return p0
.end method

.method static synthetic access$500(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;)Landroid/content/SharedPreferences;
    .locals 0

    .line 19
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->preferences:Landroid/content/SharedPreferences;

    return-object p0
.end method

.method static synthetic access$600(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;)F
    .locals 0

    .line 19
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panX:F

    return p0
.end method

.method static synthetic access$602(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;F)F
    .locals 0

    .line 19
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panX:F

    return p1
.end method

.method static synthetic access$624(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;F)F
    .locals 1

    .line 19
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panX:F

    sub-float/2addr v0, p1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panX:F

    return v0
.end method

.method static synthetic access$700(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;)F
    .locals 0

    .line 19
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panY:F

    return p0
.end method

.method static synthetic access$702(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;F)F
    .locals 0

    .line 19
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panY:F

    return p1
.end method

.method static synthetic access$724(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;F)F
    .locals 1

    .line 19
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panY:F

    sub-float/2addr v0, p1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panY:F

    return v0
.end method

.method static synthetic access$802(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;Z)Z
    .locals 0

    .line 19
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->manualZoom:Z

    return p1
.end method

.method static synthetic access$902(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;Z)Z
    .locals 0

    .line 19
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->following:Z

    return p1
.end method

.method private apply(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;)V
    .locals 18

    .line 943
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    .line 944
    nop

    .line 945
    if-eqz v2, :cond_0

    .line 946
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->scale()F

    move-result v4

    .line 947
    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panX:F

    iget v6, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->worldX:I

    int-to-float v6, v6

    mul-float/2addr v6, v4

    add-float/2addr v5, v6

    .line 948
    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panY:F

    iget v7, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->worldY:I

    int-to-float v7, v7

    mul-float/2addr v7, v4

    add-float/2addr v6, v7

    goto :goto_0

    .line 945
    :cond_0
    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 950
    :goto_0
    const/4 v7, 0x1

    if-eqz v2, :cond_2

    iget v8, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->group:I

    iget v9, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->group:I

    if-ne v8, v9, :cond_2

    iget v8, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->room:I

    iget v9, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->room:I

    if-eq v8, v9, :cond_1

    goto :goto_1

    :cond_1
    const/4 v8, 0x0

    goto :goto_2

    :cond_2
    :goto_1
    move v8, v7

    .line 951
    :goto_2
    if-nez v8, :cond_4

    iget v9, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->x:I

    iget v10, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->x:I

    if-ne v9, v10, :cond_4

    iget v9, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->y:I

    iget v10, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->y:I

    if-eq v9, v10, :cond_3

    goto :goto_3

    :cond_3
    const/4 v9, 0x0

    goto :goto_4

    :cond_4
    :goto_3
    move v9, v7

    .line 952
    :goto_4
    if-eqz v2, :cond_6

    iget v10, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->x:I

    iget v11, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->x:I

    if-eq v10, v11, :cond_5

    goto :goto_5

    :cond_5
    const/4 v10, 0x0

    goto :goto_6

    :cond_6
    :goto_5
    move v10, v7

    .line 953
    :goto_6
    if-eqz v2, :cond_8

    iget v11, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->y:I

    iget v12, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->y:I

    if-eq v11, v12, :cond_7

    goto :goto_7

    :cond_7
    const/4 v11, 0x0

    goto :goto_8

    :cond_8
    :goto_7
    move v11, v7

    .line 954
    :goto_8
    const/4 v12, 0x4

    if-eqz v2, :cond_9

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->atlas()Z

    move-result v13

    if-eqz v13, :cond_9

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->atlas()Z

    move-result v13

    if-eqz v13, :cond_9

    iget v13, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->group:I

    iget v14, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->group:I

    if-ne v13, v14, :cond_9

    iget v13, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->room:I

    and-int/lit8 v13, v13, 0xf

    iget v14, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->room:I

    and-int/lit8 v14, v14, 0xf

    sub-int/2addr v13, v14

    .line 956
    invoke-static {v13}, Ljava/lang/Math;->abs(I)I

    move-result v13

    iget v14, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->room:I

    shr-int/2addr v14, v12

    iget v15, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->room:I

    shr-int/2addr v15, v12

    sub-int/2addr v14, v15

    .line 957
    invoke-static {v14}, Ljava/lang/Math;->abs(I)I

    move-result v14

    add-int/2addr v13, v14

    if-ne v13, v7, :cond_9

    move v13, v7

    goto :goto_9

    :cond_9
    const/4 v13, 0x0

    .line 958
    :goto_9
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v14

    .line 959
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->atlas()Z

    move-result v16

    if-eqz v16, :cond_f

    .line 960
    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->room:I

    and-int/lit8 v4, v4, 0xf

    const/16 v7, 0xa0

    mul-int/2addr v4, v7

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->x:I

    add-int/2addr v4, v3

    .line 961
    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->room:I

    shr-int/2addr v3, v12

    const/16 v12, 0x80

    mul-int/2addr v3, v12

    iget v12, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->y:I

    add-int/2addr v3, v12

    .line 962
    if-eqz v2, :cond_b

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->atlas()Z

    move-result v12

    if-eqz v12, :cond_b

    iget v12, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->group:I

    iget v7, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->group:I

    if-ne v12, v7, :cond_b

    iget v7, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->worldX:I

    iget v12, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->room:I

    and-int/lit8 v12, v12, 0xf

    move/from16 v17, v11

    const/16 v11, 0xa0

    mul-int/2addr v12, v11

    iget v11, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->x:I

    add-int/2addr v12, v11

    if-ne v7, v12, :cond_a

    iget v7, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->worldY:I

    iget v11, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->room:I

    const/4 v12, 0x4

    shr-int/2addr v11, v12

    const/16 v12, 0x80

    mul-int/2addr v11, v12

    iget v12, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->y:I

    add-int/2addr v11, v12

    if-eq v7, v11, :cond_c

    :cond_a
    const/4 v7, 0x1

    goto :goto_a

    :cond_b
    move/from16 v17, v11

    :cond_c
    const/4 v7, 0x0

    .line 965
    :goto_a
    if-nez v13, :cond_e

    if-eqz v7, :cond_d

    goto :goto_b

    .line 968
    :cond_d
    iput v4, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->worldX:I

    iput v3, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->worldY:I

    goto :goto_c

    .line 966
    :cond_e
    :goto_b
    iget v7, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->worldX:I

    const/16 v11, 0xa0

    invoke-static {v7, v4, v11}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->continuousPosition(III)I

    move-result v4

    iput v4, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->worldX:I

    .line 967
    iget v4, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->worldY:I

    const/16 v7, 0x80

    invoke-static {v4, v3, v7}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->continuousPosition(III)I

    move-result v3

    iput v3, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->worldY:I

    goto :goto_c

    .line 969
    :cond_f
    move/from16 v17, v11

    iget-boolean v3, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->dungeonAtlas:Z

    if-eqz v3, :cond_10

    if-eqz v2, :cond_10

    iget-boolean v3, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->dungeonAtlas:Z

    if-eqz v3, :cond_10

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->group:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->group:I

    if-ne v3, v4, :cond_10

    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->map:Landroid/graphics/Bitmap;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->map:Landroid/graphics/Bitmap;

    if-ne v3, v4, :cond_10

    .line 971
    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->worldX:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->worldX:I

    const/16 v7, 0x100

    invoke-static {v3, v4, v7}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->continuousPosition(III)I

    move-result v3

    iput v3, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->worldX:I

    .line 972
    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->worldY:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->worldY:I

    const/16 v7, 0xb0

    invoke-static {v3, v4, v7}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->continuousPosition(III)I

    move-result v3

    iput v3, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->worldY:I

    goto :goto_d

    .line 969
    :cond_10
    :goto_c
    nop

    .line 974
    :goto_d
    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    const/4 v3, 0x1

    iput-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->detected:Z

    const-string v3, "Live"

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->message:Ljava/lang/String;

    .line 975
    if-eqz v2, :cond_11

    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->map:Landroid/graphics/Bitmap;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->map:Landroid/graphics/Bitmap;

    if-eq v3, v4, :cond_13

    .line 976
    :cond_11
    iget-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->manualZoom:Z

    if-nez v3, :cond_12

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->group:I

    const/4 v4, 0x4

    if-lt v3, v4, :cond_12

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    const/16 v4, 0x100

    if-le v3, v4, :cond_12

    const/4 v3, 0x1

    goto :goto_e

    :cond_12
    const/4 v3, 0x0

    :goto_e
    iput-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->dungeonFit:Z

    .line 977
    :cond_13
    if-eqz v8, :cond_17

    if-eqz v2, :cond_17

    .line 978
    const/4 v3, 0x0

    iput-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->cameraAnimating:Z

    .line 979
    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->map:Landroid/graphics/Bitmap;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->map:Landroid/graphics/Bitmap;

    if-eq v3, v4, :cond_16

    .line 980
    const/4 v3, 0x0

    cmpl-float v4, v5, v3

    if-ltz v4, :cond_14

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->getWidth()I

    move-result v3

    int-to-float v3, v3

    cmpg-float v3, v5, v3

    if-gtz v3, :cond_14

    .line 981
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->mapTop()F

    move-result v3

    cmpl-float v3, v6, v3

    if-ltz v3, :cond_14

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    cmpg-float v3, v6, v3

    if-gtz v3, :cond_14

    .line 982
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->scale()F

    move-result v3

    .line 983
    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->worldX:I

    int-to-float v4, v4

    mul-float/2addr v4, v3

    sub-float/2addr v5, v4

    iput v5, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panX:F

    .line 984
    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->worldY:I

    int-to-float v4, v4

    mul-float/2addr v4, v3

    sub-float/2addr v6, v4

    iput v6, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panY:F

    goto :goto_f

    .line 985
    :cond_14
    iget-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->following:Z

    if-eqz v3, :cond_15

    .line 986
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->scale()F

    move-result v3

    .line 987
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->getWidth()I

    move-result v4

    int-to-float v4, v4

    const/4 v7, 0x0

    invoke-static {v5, v7, v4}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->clamp(FFF)F

    move-result v4

    iget v5, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->worldX:I

    int-to-float v5, v5

    mul-float/2addr v5, v3

    sub-float/2addr v4, v5

    iput v4, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panX:F

    .line 988
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->mapTop()F

    move-result v4

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->getHeight()I

    move-result v5

    int-to-float v5, v5

    invoke-static {v6, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->clamp(FFF)F

    move-result v4

    iget v5, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->worldY:I

    int-to-float v5, v5

    mul-float/2addr v5, v3

    sub-float/2addr v4, v5

    iput v4, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panY:F

    goto :goto_10

    .line 985
    :cond_15
    :goto_f
    nop

    .line 991
    :cond_16
    :goto_10
    iget-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->following:Z

    if-eqz v3, :cond_17

    .line 992
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->desiredPanX()F

    move-result v3

    iput v3, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->targetPanX:F

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->desiredPanY()F

    move-result v3

    iput v3, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->targetPanY:F

    .line 993
    const/4 v3, 0x1

    iput-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->cameraAnimating:Z

    iput-wide v14, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->cameraFrameTime:J

    .line 996
    :cond_17
    if-nez v8, :cond_18

    if-eqz v9, :cond_18

    iget-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->followAfterMovement:Z

    if-eqz v3, :cond_18

    const/4 v3, 0x1

    goto :goto_11

    :cond_18
    const/4 v3, 0x0

    .line 997
    :goto_11
    if-eqz v3, :cond_19

    const/4 v4, 0x1

    iput-boolean v4, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->following:Z

    const/4 v4, 0x0

    iput-boolean v4, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->followAfterMovement:Z

    .line 998
    :cond_19
    iget-boolean v4, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->following:Z

    if-eqz v4, :cond_1f

    .line 999
    if-nez v2, :cond_1a

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->center()V

    goto :goto_12

    .line 1000
    :cond_1a
    if-eqz v3, :cond_1b

    .line 1001
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->desiredPanX()F

    move-result v1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->targetPanX:F

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->desiredPanY()F

    move-result v1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->targetPanY:F

    .line 1002
    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->cameraAnimating:Z

    iput-wide v14, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->cameraFrameTime:J

    goto :goto_12

    .line 1003
    :cond_1b
    iget-boolean v2, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->cameraAnimating:Z

    if-eqz v2, :cond_1c

    .line 1004
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->desiredPanX()F

    move-result v1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->targetPanX:F

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->desiredPanY()F

    move-result v1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->targetPanY:F

    goto :goto_12

    .line 1005
    :cond_1c
    if-eqz v9, :cond_1d

    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->atlas()Z

    move-result v2

    if-nez v2, :cond_1d

    .line 1006
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->desiredPanX()F

    move-result v1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->targetPanX:F

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->desiredPanY()F

    move-result v1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->targetPanY:F

    .line 1007
    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->cameraAnimating:Z

    iput-wide v14, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->cameraFrameTime:J

    goto :goto_12

    .line 1009
    :cond_1d
    invoke-virtual/range {p1 .. p1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->atlas()Z

    move-result v1

    if-eqz v1, :cond_1f

    .line 1010
    if-eqz v10, :cond_1e

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->centerX()V

    .line 1011
    :cond_1e
    if-eqz v17, :cond_1f

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->centerY()V

    .line 1014
    :cond_1f
    :goto_12
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->invalidate()V

    .line 1015
    return-void
.end method

.method private static bitmap([B)Landroid/graphics/Bitmap;
    .locals 2

    .line 237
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

.method private static buildDungeonMap(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;II)Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonAtlas;
    .locals 18

    .line 849
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 850
    const/4 v4, 0x1

    const/4 v5, 0x0

    const/16 v6, 0x100

    if-lt v2, v6, :cond_0

    move v7, v4

    goto :goto_0

    :cond_0
    move v7, v5

    .line 851
    :goto_0
    if-eqz v7, :cond_1

    move v8, v5

    goto :goto_1

    :cond_1
    const/16 v8, 0x30

    :goto_1
    if-eqz v7, :cond_2

    move v9, v5

    goto :goto_2

    :cond_2
    const/16 v9, 0x18

    .line 852
    :goto_2
    nop

    .line 853
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->dungeonFloors:Ljava/util/ArrayList;

    invoke-virtual {v10}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v10

    move v13, v5

    const/16 v12, 0x8

    :goto_3
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_4

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonFloor;

    .line 854
    iget v15, v14, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonFloor;->group:I

    if-ne v15, v1, :cond_3

    iget v15, v14, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonFloor;->dungeon:I

    if-ne v15, v2, :cond_3

    .line 855
    invoke-virtual {v3, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 856
    iget v15, v14, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonFloor;->minColumn:I

    invoke-static {v12, v15}, Ljava/lang/Math;->min(II)I

    move-result v12

    iget v14, v14, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonFloor;->maxColumn:I

    invoke-static {v13, v14}, Ljava/lang/Math;->max(II)I

    move-result v13

    .line 854
    :cond_3
    goto :goto_3

    .line 858
    :cond_4
    new-instance v10, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$$ExternalSyntheticLambda4;

    invoke-direct {v10}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$$ExternalSyntheticLambda4;-><init>()V

    invoke-virtual {v3, v10}, Ljava/util/ArrayList;->sort(Ljava/util/Comparator;)V

    .line 859
    nop

    .line 860
    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v10

    move v14, v5

    :goto_4
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_5

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonFloor;

    iget v11, v15, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonFloor;->maxRow:I

    iget v15, v15, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonFloor;->minRow:I

    sub-int/2addr v11, v15

    add-int/2addr v11, v4

    mul-int/lit16 v11, v11, 0xb0

    add-int/2addr v11, v9

    add-int/2addr v14, v11

    goto :goto_4

    .line 861
    :cond_5
    sub-int/2addr v13, v12

    add-int/2addr v13, v4

    mul-int/2addr v13, v6

    add-int/2addr v13, v8

    .line 862
    sget-object v10, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    invoke-static {v13, v14, v10}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v10

    .line 863
    new-instance v11, Landroid/graphics/Canvas;

    invoke-direct {v11, v10}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 864
    const/4 v13, 0x7

    const/16 v14, 0x11

    const/4 v15, 0x2

    invoke-static {v15, v13, v14}, Landroid/graphics/Color;->rgb(III)I

    move-result v13

    invoke-virtual {v11, v13}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 865
    new-instance v13, Landroid/graphics/Paint;

    invoke-direct {v13}, Landroid/graphics/Paint;-><init>()V

    invoke-virtual {v13, v5}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 866
    new-instance v14, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonAtlas;

    invoke-direct {v14, v1, v2, v10}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonAtlas;-><init>(IILandroid/graphics/Bitmap;)V

    .line 867
    nop

    .line 868
    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move v2, v5

    :goto_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonFloor;

    .line 869
    if-nez v7, :cond_7

    .line 870
    new-instance v10, Landroid/graphics/Paint;

    invoke-direct {v10}, Landroid/graphics/Paint;-><init>()V

    const/4 v15, -0x1

    invoke-virtual {v10, v15}, Landroid/graphics/Paint;->setColor(I)V

    .line 871
    const-string v15, "monospace"

    invoke-static {v15, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v15

    invoke-virtual {v10, v15}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 v15, 0x41a00000    # 20.0f

    invoke-virtual {v10, v15}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 872
    iget v15, v3, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonFloor;->baseFloor:I

    iget v4, v3, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonFloor;->floor:I

    add-int/2addr v15, v4

    .line 873
    const/4 v4, 0x3

    if-ge v15, v4, :cond_6

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "B"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    rsub-int/lit8 v6, v15, 0x3

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    goto :goto_6

    :cond_6
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v15, v15, -0x2

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "F"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    :goto_6
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 874
    add-int/lit8 v6, v2, 0x1c

    int-to-float v6, v6

    const/high16 v15, 0x40800000    # 4.0f

    invoke-virtual {v11, v4, v15, v6, v10}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 876
    :cond_7
    iget-object v4, v3, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonFloor;->positions:Ljava/util/HashMap;

    invoke-virtual {v4}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_7
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_9

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    .line 877
    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    .line 878
    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [I

    .line 879
    aget v15, v6, v5

    sub-int/2addr v15, v12

    const/16 v5, 0x100

    mul-int/2addr v15, v5

    add-int/2addr v15, v8

    const/16 v17, 0x1

    aget v6, v6, v17

    iget v5, v3, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonFloor;->minRow:I

    sub-int/2addr v6, v5

    mul-int/lit16 v6, v6, 0xb0

    add-int/2addr v6, v2

    .line 880
    iget-object v5, v14, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonAtlas;->positions:Ljava/util/HashMap;

    move-object/from16 p1, v1

    iget v1, v3, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonFloor;->floor:I

    const/16 v16, 0x8

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v1, v10

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    move-object/from16 p2, v4

    filled-new-array {v15, v6}, [I

    move-result-object v4

    invoke-virtual {v5, v1, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 881
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->assets:Ljava/util/HashMap;

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    iget v5, v3, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonFloor;->group:I

    .line 882
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    filled-new-array {v5, v10}, [Ljava/lang/Object;

    move-result-object v5

    .line 881
    const-string v10, "maps/rooms/%1x%02x.png"

    invoke-static {v4, v10, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    .line 883
    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->bitmap([B)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 884
    if-nez v1, :cond_8

    move-object/from16 v1, p1

    move-object/from16 v4, p2

    const/4 v5, 0x0

    goto :goto_7

    .line 885
    :cond_8
    int-to-float v4, v15

    int-to-float v5, v6

    invoke-virtual {v11, v1, v4, v5, v13}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 886
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 887
    move-object/from16 v1, p1

    move-object/from16 v4, p2

    const/4 v5, 0x0

    goto :goto_7

    .line 888
    :cond_9
    move-object/from16 p1, v1

    const/16 v16, 0x8

    iget v1, v3, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonFloor;->maxRow:I

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonFloor;->minRow:I

    sub-int/2addr v1, v3

    const/4 v3, 0x1

    add-int/2addr v1, v3

    mul-int/lit16 v1, v1, 0xb0

    add-int/2addr v1, v9

    add-int/2addr v2, v1

    .line 889
    move-object/from16 v1, p1

    move v4, v3

    const/4 v5, 0x0

    const/16 v6, 0x100

    goto/16 :goto_5

    .line 890
    :cond_a
    return-object v14
.end method

.method private center()V
    .locals 1

    .line 1041
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    if-nez v0, :cond_0

    return-void

    .line 1042
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->cameraAnimating:Z

    .line 1043
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->centerX()V

    .line 1044
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->centerY()V

    .line 1045
    return-void
.end method

.method private centerX()V
    .locals 1

    .line 1059
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->desiredPanX()F

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panX:F

    .line 1060
    :cond_0
    return-void
.end method

.method private centerY()V
    .locals 1

    .line 1047
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->desiredPanY()F

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panY:F

    .line 1048
    :cond_0
    return-void
.end method

.method private static clamp(FFF)F
    .locals 0

    .line 246
    invoke-static {p2, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method

.method private static continuousPosition(III)I
    .locals 8

    .line 1018
    sub-int v0, p1, p0

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    .line 1019
    const/4 v1, -0x1

    move v3, p1

    move v2, v1

    :goto_0
    const/4 v4, 0x1

    if-gt v2, v4, :cond_2

    .line 1020
    move v5, v1

    :goto_1
    if-gt v5, v4, :cond_1

    .line 1021
    mul-int v6, v2, p2

    add-int/2addr v6, p1

    mul-int/lit16 v7, v5, 0x100

    add-int/2addr v6, v7

    .line 1022
    sub-int v7, v6, p0

    invoke-static {v7}, Ljava/lang/Math;->abs(I)I

    move-result v7

    .line 1023
    if-ge v7, v0, :cond_0

    move v3, v6

    move v0, v7

    .line 1020
    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 1019
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1025
    :cond_2
    const/16 p0, 0x48

    if-gt v0, p0, :cond_3

    move p1, v3

    :cond_3
    return p1
.end method

.method private desiredPanX()F
    .locals 5

    .line 1062
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->scale()F

    move-result v0

    .line 1063
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->worldX:I

    int-to-float v1, v1

    .line 1064
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v0

    .line 1065
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->getWidth()I

    move-result v3

    int-to-float v3, v3

    cmpg-float v3, v2, v3

    const/high16 v4, 0x40000000    # 2.0f

    if-gtz v3, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    sub-float/2addr v0, v2

    div-float/2addr v0, v4

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->getWidth()I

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

    .line 1050
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->scale()F

    move-result v0

    .line 1051
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->worldY:I

    int-to-float v1, v1

    .line 1052
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->map:Landroid/graphics/Bitmap;

    .line 1053
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v0

    .line 1054
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->mapTop()F

    move-result v4

    sub-float/2addr v3, v4

    cmpg-float v3, v2, v3

    const/high16 v4, 0x40000000    # 2.0f

    if-gtz v3, :cond_0

    .line 1055
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->mapTop()F

    move-result v0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->mapTop()F

    move-result v3

    sub-float/2addr v1, v3

    sub-float/2addr v1, v2

    div-float/2addr v1, v4

    add-float/2addr v0, v1

    goto :goto_0

    .line 1056
    :cond_0
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->mapTop()F

    move-result v2

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->mapTop()F

    move-result v5

    sub-float/2addr v3, v5

    div-float/2addr v3, v4

    add-float/2addr v2, v3

    mul-float/2addr v1, v0

    sub-float v0, v2, v1

    .line 1054
    :goto_0
    return v0
.end method

.method private dp(F)F
    .locals 1

    .line 1028
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    return p1
.end method

.method private drawChest(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Chest;FFF)V
    .locals 16

    .line 1230
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Chest;->preview:Landroid/graphics/Bitmap;

    const/high16 v4, 0x40000000    # 2.0f

    const/16 v5, 0xff

    const/4 v6, -0x1

    const-wide v7, 0x3f7cac083126e979L    # 0.007

    const v9, 0x3d8f5c29    # 0.07f

    const/high16 v10, 0x3f800000    # 1.0f

    const/high16 v11, 0x41800000    # 16.0f

    if-eqz v3, :cond_0

    .line 1231
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v12

    long-to-double v12, v12

    mul-double/2addr v12, v7

    invoke-static {v12, v13}, Ljava/lang/Math;->sin(D)D

    move-result-wide v7

    double-to-float v3, v7

    mul-float/2addr v3, v9

    add-float/2addr v3, v10

    .line 1232
    mul-float v7, p6, v11

    invoke-direct {v0, v11}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->dp(F)F

    move-result v8

    invoke-static {v7, v8}, Ljava/lang/Math;->max(FF)F

    move-result v7

    mul-float/2addr v7, v3

    .line 1233
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1234
    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Chest;->preview:Landroid/graphics/Bitmap;

    new-instance v3, Landroid/graphics/RectF;

    div-float/2addr v7, v4

    sub-float v4, p4, v7

    sub-float v5, p5, v7

    add-float v6, p4, v7

    add-float v7, p5, v7

    invoke-direct {v3, v4, v5, v6, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v1, v2, v5, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1236
    return-void

    .line 1238
    :cond_0
    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Chest;->x:I

    add-int/lit8 v3, v3, -0x8

    const/4 v12, 0x0

    invoke-static {v12, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    iget v13, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Chest;->y:I

    add-int/lit8 v13, v13, -0x8

    invoke-static {v12, v13}, Ljava/lang/Math;->max(II)I

    move-result v12

    .line 1239
    invoke-virtual/range {p2 .. p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v13

    iget v14, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Chest;->x:I

    add-int/lit8 v14, v14, 0x8

    invoke-static {v13, v14}, Ljava/lang/Math;->min(II)I

    move-result v13

    invoke-virtual/range {p2 .. p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v14

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Chest;->y:I

    add-int/lit8 v2, v2, 0x8

    invoke-static {v14, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 1240
    if-le v13, v3, :cond_2

    if-gt v2, v12, :cond_1

    goto :goto_0

    .line 1241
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

    .line 1242
    mul-float v8, p6, v11

    invoke-direct {v0, v11}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->dp(F)F

    move-result v9

    invoke-static {v8, v9}, Ljava/lang/Math;->max(FF)F

    move-result v8

    mul-float/2addr v8, v7

    .line 1243
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v6}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v6, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1244
    new-instance v5, Landroid/graphics/Rect;

    invoke-direct {v5, v3, v12, v13, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v2, Landroid/graphics/RectF;

    div-float/2addr v8, v4

    sub-float v3, p4, v8

    sub-float v4, p5, v8

    add-float v6, p4, v8

    add-float v7, p5, v8

    invoke-direct {v2, v3, v4, v6, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v4, p2

    invoke-virtual {v1, v4, v5, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1246
    return-void

    .line 1240
    :cond_2
    :goto_0
    return-void
.end method

.method private drawItem(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFZ)V
    .locals 4

    .line 1249
    const/high16 v0, 0x41800000    # 16.0f

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->dp(F)F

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

    .line 1250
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

    .line 1251
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p6

    int-to-float p6, p6

    mul-float/2addr p6, p5

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, p5

    .line 1252
    new-instance p5, Landroid/graphics/RectF;

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr p6, v1

    sub-float v2, p3, p6

    div-float/2addr v0, v1

    sub-float v1, p4, v0

    add-float/2addr p3, p6

    add-float/2addr p4, v0

    invoke-direct {p5, v2, v1, p3, p4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 1253
    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    const/4 p4, -0x1

    invoke-virtual {p3, p4}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    const/16 p4, 0xff

    invoke-virtual {p3, p4}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1254
    const/4 p3, 0x0

    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p5, p4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1255
    return-void
.end method

.method private drawItemPopup(Landroid/graphics/Canvas;)V
    .locals 16

    .line 1258
    move-object/from16 v0, p0

    move-object/from16 v7, p1

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->itemPopupName:Ljava/lang/String;

    if-eqz v1, :cond_2

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iget-wide v3, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->itemPopupExpires:J

    cmp-long v1, v1, v3

    if-ltz v1, :cond_0

    goto/16 :goto_0

    .line 1259
    :cond_0
    const/high16 v1, 0x42200000    # 40.0f

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->dp(F)F

    move-result v1

    const/high16 v2, 0x41600000    # 14.0f

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->dp(F)F

    move-result v2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v0, v8}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->dp(F)F

    move-result v3

    const/high16 v4, 0x41a00000    # 20.0f

    invoke-direct {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->dp(F)F

    move-result v4

    .line 1260
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    const-string v6, "monospace"

    const/4 v9, 0x1

    invoke-static {v6, v9}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1261
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v5, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1262
    const/high16 v9, 0x40000000    # 2.0f

    mul-float v5, v2, v9

    add-float/2addr v5, v1

    add-float/2addr v5, v3

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->itemPopupName:Ljava/lang/String;

    invoke-virtual {v6, v10}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v6

    add-float/2addr v5, v6

    .line 1263
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->getWidth()I

    move-result v6

    int-to-float v6, v6

    const v10, 0x3f6147ae    # 0.88f

    mul-float/2addr v6, v10

    div-float/2addr v6, v5

    const/high16 v5, 0x40200000    # 2.5f

    invoke-static {v5, v6}, Ljava/lang/Math;->min(FF)F

    move-result v5

    .line 1264
    mul-float v10, v1, v5

    mul-float v11, v2, v5

    mul-float/2addr v3, v5

    .line 1265
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    mul-float/2addr v4, v5

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 1266
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->itemPopupName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    .line 1267
    add-float v2, v10, v11

    add-float/2addr v2, v3

    add-float/2addr v2, v11

    add-float/2addr v2, v1

    .line 1268
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v1, v2

    div-float/2addr v1, v9

    .line 1269
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->mapTop()F

    move-result v2

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->getHeight()I

    move-result v4

    int-to-float v4, v4

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->mapTop()F

    move-result v5

    sub-float/2addr v4, v5

    sub-float/2addr v4, v10

    div-float/2addr v4, v9

    add-float v12, v2, v4

    .line 1270
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v13, -0x1

    invoke-virtual {v2, v13}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v4, 0xff

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 1271
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->itemPopupIcon:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_1

    .line 1272
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->itemPopupIcon:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float v2, v10, v2

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->itemPopupIcon:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float v4, v10, v4

    invoke-static {v2, v4}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 1273
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->itemPopupIcon:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v2

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->itemPopupIcon:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v5, v2

    .line 1274
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->itemPopupIcon:Landroid/graphics/Bitmap;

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

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v7, v2, v5, v6, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1277
    :cond_1
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    const v4, -0x888889

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 1278
    add-float/2addr v1, v10

    add-float v2, v1, v11

    add-float v14, v2, v3

    add-float v5, v12, v10

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v3, v12

    move v4, v14

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1279
    add-float/2addr v14, v11

    .line 1280
    div-float/2addr v10, v9

    add-float/2addr v12, v10

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->ascent()F

    move-result v1

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->descent()F

    move-result v2

    add-float/2addr v1, v2

    div-float/2addr v1, v9

    sub-float/2addr v12, v1

    .line 1281
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v2, 0x23

    invoke-static {v2, v2, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->itemPopupName:Ljava/lang/String;

    invoke-direct {v0, v8}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->dp(F)F

    move-result v2

    add-float/2addr v2, v14

    invoke-direct {v0, v8}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->dp(F)F

    move-result v3

    add-float/2addr v3, v12

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1282
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v13}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->itemPopupName:Ljava/lang/String;

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v14, v12, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1283
    return-void

    .line 1258
    :cond_2
    :goto_0
    return-void
.end method

.method private static gbcChannel(D)I
    .locals 2

    .line 938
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

    .line 939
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

    .line 929
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->u([BI)I

    move-result v0

    add-int/lit8 p1, p1, 0x1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->u([BI)I

    move-result p0

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    .line 930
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

    .line 931
    shr-int/lit8 p0, p0, 0xa

    and-int/lit8 p0, p0, 0x1f

    int-to-double p0, p0

    div-double/2addr p0, v2

    invoke-static {p0, p1, v4, v5}, Ljava/lang/Math;->pow(DD)D

    move-result-wide p0

    .line 932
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

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->gbcChannel(D)I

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

    .line 933
    invoke-static {v8, v9}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->gbcChannel(D)I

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

    .line 934
    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->gbcChannel(D)I

    move-result p0

    .line 932
    invoke-static {v2, v3, p0}, Landroid/graphics/Color;->rgb(III)I

    move-result p0

    return p0
.end method

.method private static iconKey(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 238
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

    .line 240
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 241
    const-string v1, "rupee"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string p0, "rupees"

    return-object p0

    .line 242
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

    .line 243
    :cond_1
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->iconKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 242
    :cond_2
    :goto_0
    return-object v1
.end method

.method private label(Landroid/graphics/Canvas;Ljava/lang/String;FFIF)V
    .locals 2

    .line 1332
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p5}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    const-string v0, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p5, v0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 1333
    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    invoke-direct {p0, p6}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->dp(F)F

    move-result p6

    invoke-virtual {p5, p6}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, p5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 1334
    return-void
.end method

.method static synthetic lambda$buildDungeonMap$7(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonFloor;Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonFloor;)I
    .locals 0

    .line 858
    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonFloor;->floor:I

    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonFloor;->floor:I

    invoke-static {p1, p0}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$poll$5(IILcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;)Z
    .locals 1

    .line 589
    iget v0, p2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;->x:I

    add-int/lit8 v0, v0, 0x4

    sub-int/2addr v0, p0

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result p0

    const/16 v0, 0xa

    if-gt p0, v0, :cond_0

    iget p0, p2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;->y:I

    add-int/lit8 p0, p0, 0x8

    sub-int/2addr p0, p1

    .line 590
    invoke-static {p0}, Ljava/lang/Math;->abs(I)I

    move-result p0

    const/16 p1, 0xc

    if-gt p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 589
    :goto_0
    return p0
.end method

.method private mapTop()F
    .locals 1

    .line 86
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->mapOnly:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/high16 v0, 0x42280000    # 42.0f

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->dp(F)F

    move-result v0

    :goto_0
    return v0
.end method

.method private static mobileCharacter(I)Z
    .locals 0

    .line 272
    sparse-switch p0, :sswitch_data_0

    .line 278
    const/4 p0, 0x0

    return p0

    .line 277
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

    .line 282
    sparse-switch p0, :sswitch_data_0

    .line 294
    const/4 p0, 0x0

    return p0

    .line 293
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

    .line 894
    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 895
    :cond_0
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    .line 896
    mul-int v10, v8, v9

    new-array v11, v10, [I

    .line 897
    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x0

    move-object v0, p0

    move-object v1, v11

    move v3, v8

    move v6, v8

    move v7, v9

    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 898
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

    .line 899
    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_2

    move v4, v0

    :goto_1
    if-ge v4, v1, :cond_1

    .line 900
    aget-object v5, p0, v3

    mul-int/lit8 v6, v3, 0x8

    mul-int/lit8 v7, v4, 0x2

    add-int/2addr v6, v7

    invoke-static {p1, v6}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->gbcColor([BI)I

    move-result v6

    aput v6, v5, v4

    .line 899
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 901
    :cond_2
    nop

    :goto_2
    if-ge v0, v10, :cond_3

    .line 902
    aget p1, v11, v0

    .line 903
    shr-int/lit8 v1, p1, 0x10

    and-int/lit8 v1, v1, 0x7

    aget-object v1, p0, v1

    shr-int/2addr p1, v2

    and-int/lit8 p1, p1, 0x3

    aget p1, v1, p1

    aput p1, v11, v0

    .line 901
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 905
    :cond_3
    sget-object p0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v11, v8, v9, p0}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method private poll(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;)V
    .locals 66

    .line 304
    move-object/from16 v10, p0

    move-object/from16 v11, p1

    iget-object v1, v10, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;

    if-ne v1, v11, :cond_b4

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->isShown()Z

    move-result v1

    if-nez v1, :cond_0

    move-object v2, v10

    goto/16 :goto_6b

    .line 306
    :cond_0
    :try_start_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 307
    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->pair:Ljava/lang/reflect/Constructor;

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

    .line 308
    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->pair:Ljava/lang/reflect/Constructor;

    const-wide/32 v5, 0xcc2d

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

    .line 309
    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->pair:Ljava/lang/reflect/Constructor;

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

    .line 310
    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->pair:Ljava/lang/reflect/Constructor;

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

    .line 311
    iget v2, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->objectRoom:I

    const/16 v3, 0x40

    const/16 v13, 0x38

    if-ne v2, v13, :cond_1

    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->pair:Ljava/lang/reflect/Constructor;

    const-wide/32 v14, 0x10f00

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    filled-new-array {v9, v14}, [Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v2, v9}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 312
    :cond_1
    iget v2, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->lastGroup:I

    const/4 v9, 0x6

    const-wide/32 v16, 0xc900

    const/4 v14, 0x4

    const/4 v15, 0x1

    if-eqz v2, :cond_5

    iget v2, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->lastGroup:I

    if-ne v2, v15, :cond_2

    goto :goto_2

    .line 314
    :cond_2
    iget v2, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->lastGroup:I

    if-lt v2, v14, :cond_7

    .line 315
    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->pair:Ljava/lang/reflect/Constructor;

    iget v13, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->lastGroup:I

    if-eq v13, v14, :cond_4

    iget v13, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->lastGroup:I

    if-ne v13, v9, :cond_3

    goto :goto_0

    .line 316
    :cond_3
    const-wide/32 v20, 0xca00

    goto :goto_1

    :cond_4
    :goto_0
    move-wide/from16 v20, v16

    .line 315
    :goto_1
    invoke-static/range {v20 .. v21}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    .line 316
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    filled-new-array {v13, v14}, [Ljava/lang/Object;

    move-result-object v13

    .line 315
    invoke-virtual {v2, v13}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 313
    :cond_5
    :goto_2
    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->pair:Ljava/lang/reflect/Constructor;

    iget v13, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->lastGroup:I

    if-nez v13, :cond_6

    const-wide/32 v13, 0xc700

    goto :goto_3

    :cond_6
    const-wide/32 v13, 0xc800

    :goto_3
    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    filled-new-array {v13, v14}, [Ljava/lang/Object;

    move-result-object v13

    invoke-virtual {v2, v13}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 317
    :cond_7
    :goto_4
    iget v2, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->scanSlot:I

    .line 318
    const/4 v13, 0x0

    move v14, v13

    :goto_5
    const-wide/16 v21, 0x100

    const/16 v3, 0xf

    const/4 v9, 0x2

    if-ge v14, v9, :cond_8

    .line 319
    add-int/lit8 v9, v2, -0x1

    add-int/2addr v9, v14

    rem-int/2addr v9, v3

    add-int/2addr v9, v15

    .line 320
    iget-object v3, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->pair:Ljava/lang/reflect/Constructor;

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

    .line 318
    add-int/lit8 v14, v14, 0x1

    const/16 v3, 0x40

    const/16 v4, 0x10

    const-wide/32 v5, 0xcc2d

    const/4 v9, 0x6

    goto :goto_5

    .line 322
    :cond_8
    add-int/lit8 v4, v2, 0x1

    rem-int/2addr v4, v3

    add-int/2addr v4, v15

    iput v4, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->scanSlot:I

    .line 323
    iget-object v4, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->read:Ljava/lang/reflect/Method;

    iget-object v5, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->client:Ljava/lang/Object;

    const-wide/16 v28, 0xfa

    invoke-static/range {v28 .. v29}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    filled-new-array {v1, v6}, [Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v4, v5, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    .line 324
    const-wide/16 v4, 0x134

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    const-wide/32 v5, 0xcc2d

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

    .line 325
    if-eqz v4, :cond_b3

    array-length v14, v4

    const/16 v7, 0x10

    if-lt v14, v7, :cond_b3

    aget-byte v7, v4, v13

    const/16 v8, 0x5a

    if-ne v7, v8, :cond_b3

    aget-byte v7, v4, v15

    const/16 v8, 0x45

    if-ne v7, v8, :cond_b3

    aget-byte v7, v4, v9

    const/16 v8, 0x4c

    if-ne v7, v8, :cond_b3

    const/4 v7, 0x3

    aget-byte v8, v4, v7

    const/16 v14, 0x44

    if-ne v8, v14, :cond_b3

    const/4 v8, 0x6

    aget-byte v4, v4, v8

    const/16 v8, 0x4e

    if-eq v4, v8, :cond_9

    move-object v2, v10

    goto/16 :goto_69

    .line 329
    :cond_9
    if-eqz v5, :cond_b2

    array-length v4, v5

    const/16 v8, 0x12

    if-lt v4, v8, :cond_b2

    if-eqz v6, :cond_b2

    array-length v4, v6

    const/16 v8, 0x40

    if-ge v4, v8, :cond_a

    move-object v2, v10

    goto/16 :goto_68

    .line 330
    :cond_a
    invoke-static {v5, v13}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->u([BI)I

    move-result v14

    invoke-static {v5, v7}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->u([BI)I

    move-result v8

    const/16 v4, 0xd

    invoke-static {v6, v4}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->u([BI)I

    move-result v33

    const/16 v4, 0xb

    invoke-static {v6, v4}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->u([BI)I

    move-result v3

    const/16 v4, 0x8

    invoke-static {v6, v4}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->u([BI)I

    move-result v32

    and-int/lit8 v35, v32, 0x3

    .line 331
    const/4 v4, 0x7

    if-gt v14, v4, :cond_b1

    invoke-static {v6, v13}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->u([BI)I

    move-result v4

    if-eqz v4, :cond_b1

    if-lt v14, v9, :cond_b

    const/16 v4, 0xc0

    if-le v3, v4, :cond_b

    move-object v2, v10

    goto/16 :goto_67

    .line 332
    :cond_b
    iput v14, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->lastGroup:I

    .line 333
    if-nez v14, :cond_c

    const/16 v4, 0x38

    if-ne v8, v4, :cond_c

    .line 334
    const-wide/32 v36, 0x10f00

    invoke-static/range {v36 .. v37}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    .line 335
    if-eqz v4, :cond_c

    array-length v7, v4

    const/16 v13, 0x40

    if-ne v7, v13, :cond_c

    iget-object v7, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->treePalette:[B

    .line 336
    invoke-static {v4, v7}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v7

    if-nez v7, :cond_c

    .line 337
    invoke-virtual {v4}, [B->clone()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [B

    iput-object v7, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->treePalette:[B

    .line 338
    iget-object v7, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->treePaletteIndices:Landroid/graphics/Bitmap;

    invoke-static {v7, v4}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paletteOverlay(Landroid/graphics/Bitmap;[B)Landroid/graphics/Bitmap;

    move-result-object v4

    iput-object v4, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->treeOverlay:Landroid/graphics/Bitmap;

    .line 341
    :cond_c
    if-ge v14, v9, :cond_10

    .line 342
    if-nez v14, :cond_d

    const-wide/32 v36, 0xc700

    goto :goto_6

    :cond_d
    const-wide/32 v36, 0xc800

    :goto_6
    invoke-static/range {v36 .. v37}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    .line 343
    if-eqz v4, :cond_10

    array-length v7, v4

    if-ne v7, v12, :cond_10

    .line 344
    iget-object v7, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->roomFlags:[[B

    aget-object v7, v7, v14

    .line 345
    if-eqz v7, :cond_f

    const/4 v13, 0x0

    :goto_7
    if-ge v13, v12, :cond_f

    .line 346
    aget-byte v23, v7, v13

    aget-byte v36, v4, v13

    xor-int v12, v23, v36

    and-int/lit16 v12, v12, 0xef

    if-eqz v12, :cond_e

    .line 347
    iget-object v12, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->remembered:Ljava/util/HashMap;

    mul-int/lit16 v15, v14, 0x100

    add-int/2addr v15, v13

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-virtual {v12, v15}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 345
    :cond_e
    add-int/lit8 v13, v13, 0x1

    const/16 v12, 0x100

    const/4 v15, 0x1

    goto :goto_7

    .line 348
    :cond_f
    iget-object v7, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->roomFlags:[[B

    aput-object v4, v7, v14

    .line 351
    :cond_10
    iget v4, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->objectRoom:I

    mul-int/lit16 v7, v14, 0x100

    add-int v12, v7, v8

    if-eq v4, v12, :cond_11

    const/4 v4, 0x1

    goto :goto_8

    :cond_11
    const/4 v4, 0x0

    .line 352
    :goto_8
    if-eqz v4, :cond_12

    iget-object v13, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->objectData:Ljava/util/HashMap;

    invoke-virtual {v13}, Ljava/util/HashMap;->clear()V

    iget-object v13, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->spritePages:Ljava/util/HashMap;

    invoke-virtual {v13}, Ljava/util/HashMap;->clear()V

    iput v12, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->objectRoom:I

    .line 353
    :cond_12
    const/4 v13, 0x0

    :goto_9
    if-ge v13, v9, :cond_14

    .line 354
    const/4 v15, 0x1

    add-int/lit8 v23, v2, -0x1

    add-int v23, v23, v13

    const/16 v30, 0xf

    rem-int/lit8 v23, v23, 0xf

    add-int/lit8 v9, v23, 0x1

    .line 355
    move v15, v2

    move/from16 v38, v3

    int-to-long v2, v9

    mul-long v2, v2, v21

    const-wide/32 v28, 0xd000

    add-long v2, v2, v28

    .line 356
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {v1, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [B

    .line 357
    if-eqz v9, :cond_13

    move/from16 v39, v15

    iget-object v15, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->objectData:Ljava/util/HashMap;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v15, v2, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_5

    goto :goto_a

    :cond_13
    move/from16 v39, v15

    .line 353
    :goto_a
    add-int/lit8 v13, v13, 0x1

    move/from16 v3, v38

    move/from16 v2, v39

    const/4 v9, 0x2

    goto :goto_9

    .line 359
    :cond_14
    move/from16 v38, v3

    if-eqz v4, :cond_19

    .line 361
    :try_start_1
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 362
    iget-object v3, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->pair:Ljava/lang/reflect/Constructor;

    const-wide/32 v26, 0xcc2d

    invoke-static/range {v26 .. v27}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    const/16 v13, 0x12

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    filled-new-array {v9, v13}, [Ljava/lang/Object;

    move-result-object v9

    invoke-virtual {v3, v9}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 363
    const/4 v3, 0x1

    :goto_b
    const/16 v9, 0x10

    if-ge v3, v9, :cond_15

    .line 364
    iget-object v9, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->pair:Ljava/lang/reflect/Constructor;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    move-object v13, v6

    move v15, v7

    int-to-long v6, v3

    mul-long v6, v6, v21

    const-wide/32 v28, 0xd000

    add-long v6, v6, v28

    :try_start_2
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    move-object/from16 v39, v13

    const/16 v7, 0x100

    :try_start_3
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    filled-new-array {v6, v13}, [Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v9, v6}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 363
    add-int/lit8 v3, v3, 0x1

    move v7, v15

    move-object/from16 v6, v39

    goto :goto_b

    .line 376
    :catch_0
    move-exception v0

    move-object/from16 v39, v13

    goto/16 :goto_e

    .line 365
    :cond_15
    move-object/from16 v39, v6

    move v15, v7

    iget-object v3, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->read:Ljava/lang/reflect/Method;

    iget-object v6, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->client:Ljava/lang/Object;

    .line 366
    const-wide/16 v40, 0x190

    invoke-static/range {v40 .. v41}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    filled-new-array {v2, v7}, [Ljava/lang/Object;

    move-result-object v2

    .line 365
    invoke-virtual {v3, v6, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    .line 367
    const-wide/32 v6, 0xcc2d

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    .line 368
    if-eqz v3, :cond_18

    array-length v6, v3

    const/4 v7, 0x4

    if-lt v6, v7, :cond_18

    .line 369
    const/4 v6, 0x0

    invoke-static {v3, v6}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->u([BI)I

    move-result v7

    if-ne v7, v14, :cond_18

    const/4 v6, 0x3

    invoke-static {v3, v6}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->u([BI)I

    move-result v3

    if-ne v3, v8, :cond_18

    .line 370
    const/4 v3, 0x1

    :goto_c
    const/16 v6, 0x10

    if-ge v3, v6, :cond_18

    .line 371
    int-to-long v6, v3

    mul-long v6, v6, v21

    const-wide/32 v26, 0xd000

    add-long v6, v6, v26

    .line 372
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-interface {v2, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [B

    .line 373
    if-eqz v9, :cond_16

    array-length v13, v9

    move-object/from16 v26, v2

    const/16 v2, 0x100

    if-ne v13, v2, :cond_17

    .line 374
    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->objectData:Ljava/util/HashMap;

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v2, v6, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_d

    .line 373
    :cond_16
    move-object/from16 v26, v2

    .line 370
    :cond_17
    :goto_d
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v2, v26

    goto :goto_c

    .line 376
    :catch_1
    move-exception v0

    goto :goto_e

    :catch_2
    move-exception v0

    move-object/from16 v39, v6

    move v15, v7

    :cond_18
    :goto_e
    goto :goto_f

    .line 359
    :cond_19
    move-object/from16 v39, v6

    move v15, v7

    .line 378
    :goto_f
    const/4 v2, 0x6

    if-lt v14, v2, :cond_1a

    add-int/lit8 v2, v14, -0x2

    move v13, v2

    goto :goto_10

    :cond_1a
    move v13, v14

    .line 379
    :goto_10
    :try_start_4
    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->rooms:Ljava/util/HashMap;

    mul-int/lit16 v3, v13, 0x100

    add-int v6, v3, v8

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/json/JSONObject;

    .line 380
    if-nez v2, :cond_1b

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$$ExternalSyntheticLambda1;

    invoke-direct {v1, v10, v11}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$$ExternalSyntheticLambda1;-><init>(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;)V

    invoke-virtual {v10, v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 381
    :cond_1b
    iget-object v7, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->maps:Ljava/util/HashMap;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/graphics/Bitmap;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_5

    .line 382
    if-nez v7, :cond_1e

    :try_start_5
    iget-object v7, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->assets:Ljava/util/HashMap;

    const-string v9, "image"

    invoke-virtual {v2, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [B

    invoke-static {v7}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->bitmap([B)Landroid/graphics/Bitmap;

    move-result-object v7

    .line 383
    if-nez v7, :cond_1c

    return-void

    .line 384
    :cond_1c
    iget-object v9, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->maps:Ljava/util/HashMap;

    invoke-virtual {v9}, Ljava/util/HashMap;->size()I

    move-result v9

    const/16 v10, 0x10

    if-le v9, v10, :cond_1d

    iget-object v9, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->maps:Ljava/util/HashMap;

    invoke-virtual {v9}, Ljava/util/HashMap;->clear()V

    :cond_1d
    iget-object v9, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->maps:Ljava/util/HashMap;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v9, v10, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v10, v7

    goto :goto_11

    .line 649
    :catch_3
    move-exception v0

    move-object/from16 v2, p0

    goto/16 :goto_6a

    .line 382
    :cond_1e
    move-object v10, v7

    .line 385
    :goto_11
    nop

    .line 386
    nop

    .line 387
    nop

    .line 388
    const/16 v26, 0x0

    const/4 v7, 0x2

    if-ge v14, v7, :cond_20

    iget-object v5, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->worlds:[Landroid/graphics/Bitmap;

    aget-object v5, v5, v14

    .line 389
    if-nez v5, :cond_1f

    iget-object v5, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->assets:Ljava/util/HashMap;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "maps/world_"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, ".png"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->bitmap([B)Landroid/graphics/Bitmap;

    move-result-object v5

    .line 390
    iget-object v7, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->worlds:[Landroid/graphics/Bitmap;

    aput-object v5, v7, v14

    move/from16 v27, v6

    move-object/from16 v40, v10

    move-object/from16 v9, v26

    const/16 v51, 0x0

    const/16 v52, 0x0

    move-object v10, v5

    goto/16 :goto_18

    .line 389
    :cond_1f
    move/from16 v27, v6

    move-object/from16 v40, v10

    move-object/from16 v9, v26

    const/16 v51, 0x0

    const/16 v52, 0x0

    move-object v10, v5

    goto/16 :goto_18

    .line 391
    :cond_20
    const/4 v7, 0x4

    if-lt v13, v7, :cond_2d

    .line 392
    const/16 v7, 0xc

    invoke-static {v5, v7}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->u([BI)I

    move-result v7

    const/16 v9, 0xe

    invoke-static {v5, v9}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->u([BI)I

    move-result v5

    .line 393
    nop

    .line 394
    iget-object v9, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->dungeonAtlas:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonAtlas;

    if-eqz v9, :cond_24

    iget-object v9, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->dungeonAtlas:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonAtlas;

    iget v9, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonAtlas;->group:I

    if-ne v9, v13, :cond_24

    .line 395
    iget-object v9, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->dungeonFloors:Ljava/util/ArrayList;

    invoke-virtual {v9}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_12
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v27

    if-eqz v27, :cond_23

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v27

    move-object/from16 v34, v9

    move-object/from16 v9, v27

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonFloor;

    .line 396
    move/from16 v27, v6

    iget v6, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonFloor;->group:I

    if-ne v6, v13, :cond_21

    iget v6, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonFloor;->dungeon:I

    move-object/from16 v40, v10

    iget-object v10, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->dungeonAtlas:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonAtlas;

    iget v10, v10, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonAtlas;->dungeon:I

    if-ne v6, v10, :cond_22

    iget-object v6, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonFloor;->positions:Ljava/util/HashMap;

    .line 398
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_22

    goto :goto_14

    .line 396
    :cond_21
    move-object/from16 v40, v10

    :cond_22
    move/from16 v6, v27

    move-object/from16 v9, v34

    move-object/from16 v10, v40

    goto :goto_12

    .line 395
    :cond_23
    move/from16 v27, v6

    move-object/from16 v40, v10

    goto :goto_13

    .line 394
    :cond_24
    move/from16 v27, v6

    move-object/from16 v40, v10

    .line 399
    :goto_13
    move-object/from16 v9, v26

    :goto_14
    iget-object v6, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->dungeonFloors:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_15
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_28

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonFloor;

    .line 400
    if-nez v9, :cond_26

    move-object/from16 v34, v6

    iget v6, v10, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonFloor;->group:I

    if-ne v6, v13, :cond_25

    iget v6, v10, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonFloor;->dungeon:I

    if-ne v6, v7, :cond_25

    iget v6, v10, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonFloor;->floor:I

    if-ne v6, v5, :cond_25

    iget-object v6, v10, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonFloor;->positions:Ljava/util/HashMap;

    .line 401
    move/from16 v41, v5

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_27

    .line 402
    move-object v9, v10

    goto :goto_17

    .line 400
    :cond_25
    move/from16 v41, v5

    goto :goto_16

    :cond_26
    move/from16 v41, v5

    move-object/from16 v34, v6

    :cond_27
    :goto_16
    move-object/from16 v6, v34

    move/from16 v5, v41

    goto :goto_15

    .line 404
    :cond_28
    :goto_17
    if-nez v9, :cond_2a

    iget-object v5, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->dungeonFloors:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_29
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2a

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonFloor;

    .line 405
    iget v7, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonFloor;->group:I

    if-ne v7, v13, :cond_29

    iget-object v7, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonFloor;->positions:Ljava/util/HashMap;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v7, v10}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_29

    .line 406
    move-object v9, v6

    .line 408
    :cond_2a
    if-eqz v9, :cond_2e

    .line 409
    iget-object v5, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->dungeonAtlas:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonAtlas;

    .line 410
    if-eqz v5, :cond_2b

    iget v6, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonAtlas;->group:I

    if-ne v6, v13, :cond_2b

    iget v6, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonAtlas;->dungeon:I

    iget v7, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonFloor;->dungeon:I

    if-eq v6, v7, :cond_2c

    .line 411
    :cond_2b
    iget v5, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonFloor;->dungeon:I

    invoke-static {v11, v13, v5}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->buildDungeonMap(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;II)Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonAtlas;

    move-result-object v5

    .line 412
    iput-object v5, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->dungeonAtlas:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonAtlas;

    .line 414
    :cond_2c
    iget-object v6, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonAtlas;->image:Landroid/graphics/Bitmap;

    .line 415
    nop

    .line 416
    iget-object v7, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonAtlas;->positions:Ljava/util/HashMap;

    iget v9, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonFloor;->floor:I

    const/16 v10, 0x8

    shl-int/2addr v9, v10

    or-int/2addr v9, v8

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [I

    .line 417
    const/4 v9, 0x0

    aget v10, v7, v9

    const/4 v9, 0x1

    aget v7, v7, v9

    move-object v9, v5

    move/from16 v52, v7

    move/from16 v51, v10

    move-object v10, v6

    goto :goto_18

    .line 391
    :cond_2d
    move/from16 v27, v6

    move-object/from16 v40, v10

    .line 420
    :cond_2e
    move-object/from16 v9, v26

    move-object v10, v9

    const/16 v51, 0x0

    const/16 v52, 0x0

    :goto_18
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 421
    nop

    .line 422
    const-wide/32 v6, 0xcf00

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v1, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    .line 423
    const-string v7, "layout"

    move/from16 v34, v3

    const-string v3, ""

    invoke-virtual {v2, v7, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 424
    const/4 v7, 0x4

    if-lt v14, v7, :cond_2f

    move-object/from16 v41, v1

    const/16 v1, 0x10

    goto :goto_19

    :cond_2f
    const/16 v20, 0xa

    move-object/from16 v41, v1

    move/from16 v1, v20

    :goto_19
    if-lt v14, v7, :cond_30

    const/16 v7, 0xb

    goto :goto_1a

    :cond_30
    const/16 v7, 0x8

    .line 425
    :goto_1a
    move/from16 v42, v13

    if-nez v4, :cond_3d

    if-eqz v6, :cond_3d

    array-length v13, v6

    move-object/from16 v45, v9

    mul-int/lit8 v9, v7, 0x10

    if-lt v13, v9, :cond_3c

    .line 426
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v9

    mul-int v13, v1, v7

    const/16 v36, 0x2

    mul-int/lit8 v13, v13, 0x2

    if-lt v9, v13, :cond_3b

    .line 427
    const/4 v9, 0x0

    :goto_1b
    if-ge v9, v7, :cond_36

    const/4 v13, 0x0

    :goto_1c
    if-ge v13, v1, :cond_35

    .line 428
    mul-int v46, v9, v1

    add-int v46, v46, v13

    .line 429
    move/from16 v47, v1

    const/16 v36, 0x2

    mul-int/lit8 v1, v46, 0x2

    move/from16 v46, v15

    add-int/lit8 v15, v1, 0x2

    invoke-virtual {v3, v1, v15}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    const/16 v15, 0x10

    invoke-static {v1, v15}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v1

    .line 430
    mul-int/lit8 v15, v9, 0x10

    move-object/from16 v48, v3

    add-int v3, v15, v13

    invoke-static {v6, v3}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->u([BI)I

    move-result v3

    .line 431
    move-object/from16 v49, v10

    const/4 v10, 0x2

    if-ge v14, v10, :cond_31

    const/16 v10, 0x38

    if-ne v8, v10, :cond_31

    const/16 v10, 0x80

    if-lt v1, v10, :cond_31

    const/16 v10, 0x8f

    if-gt v1, v10, :cond_31

    .line 432
    move/from16 v53, v8

    move/from16 v50, v12

    goto :goto_1f

    .line 433
    :cond_31
    if-eq v3, v1, :cond_34

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$TileChange;

    .line 434
    const/4 v10, 0x2

    if-ge v14, v10, :cond_32

    and-int/lit8 v10, v8, 0xf

    move/from16 v50, v12

    const/16 v12, 0xa0

    mul-int/2addr v10, v12

    goto :goto_1d

    :cond_32
    move/from16 v50, v12

    move/from16 v10, v51

    :goto_1d
    mul-int/lit8 v12, v13, 0x10

    add-int/2addr v10, v12

    .line 435
    const/4 v12, 0x2

    if-ge v14, v12, :cond_33

    shr-int/lit8 v12, v8, 0x4

    move/from16 v53, v8

    const/16 v8, 0x80

    mul-int/2addr v12, v8

    goto :goto_1e

    :cond_33
    move/from16 v53, v8

    move/from16 v12, v52

    :goto_1e
    add-int/2addr v12, v15

    invoke-direct {v1, v10, v12, v3}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$TileChange;-><init>(III)V

    .line 433
    invoke-virtual {v5, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1f

    :cond_34
    move/from16 v53, v8

    move/from16 v50, v12

    .line 427
    :goto_1f
    add-int/lit8 v13, v13, 0x1

    move/from16 v15, v46

    move/from16 v1, v47

    move-object/from16 v3, v48

    move-object/from16 v10, v49

    move/from16 v12, v50

    move/from16 v8, v53

    goto :goto_1c

    :cond_35
    move/from16 v47, v1

    move-object/from16 v48, v3

    move/from16 v53, v8

    move-object/from16 v49, v10

    move/from16 v50, v12

    move/from16 v46, v15

    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_1b

    .line 437
    :cond_36
    move/from16 v53, v8

    move-object/from16 v49, v10

    move/from16 v50, v12

    move/from16 v46, v15

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v3, 0x4

    if-lt v14, v3, :cond_37

    const/16 v3, 0x60

    goto :goto_20

    :cond_37
    const/16 v3, 0x18

    :goto_20
    if-le v1, v3, :cond_38

    invoke-virtual {v5}, Ljava/util/ArrayList;->clear()V

    .line 438
    :cond_38
    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3e

    .line 439
    const-string v1, "tileset"

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 440
    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->metatiles:Ljava/util/HashMap;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Bitmap;

    .line 441
    if-nez v2, :cond_3a

    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->assets:Ljava/util/HashMap;

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v8, "maps/tilesets/%02x.png"

    .line 442
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    filled-new-array {v9}, [Ljava/lang/Object;

    move-result-object v9

    .line 441
    invoke-static {v3, v8, v9}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->bitmap([B)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 443
    if-eqz v2, :cond_39

    iget-object v3, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->metatiles:Ljava/util/HashMap;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v3, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 446
    :cond_39
    move-object v10, v2

    goto :goto_23

    .line 441
    :cond_3a
    move-object v10, v2

    goto :goto_23

    .line 426
    :cond_3b
    move/from16 v53, v8

    move-object/from16 v49, v10

    move/from16 v50, v12

    move/from16 v46, v15

    goto :goto_22

    .line 425
    :cond_3c
    move/from16 v53, v8

    goto :goto_21

    :cond_3d
    move/from16 v53, v8

    move-object/from16 v45, v9

    :goto_21
    move-object/from16 v49, v10

    move/from16 v50, v12

    move/from16 v46, v15

    .line 446
    :cond_3e
    :goto_22
    move-object/from16 v10, v26

    :goto_23
    if-nez v4, :cond_40

    if-eqz v6, :cond_40

    array-length v1, v6

    const/16 v2, 0x10

    mul-int/2addr v7, v2

    if-lt v1, v7, :cond_40

    .line 447
    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_24
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$TileChange;

    iput-object v10, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$TileChange;->sheet:Landroid/graphics/Bitmap;

    goto :goto_24

    .line 448
    :cond_3f
    iget-object v1, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->tileMemory:Ljava/util/HashMap;

    invoke-static/range {v50 .. v50}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v5}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v1, v2, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 450
    :cond_40
    const/4 v1, 0x2

    if-lt v14, v1, :cond_42

    if-eqz v49, :cond_41

    goto :goto_25

    :cond_41
    move-object/from16 v47, v10

    move-object/from16 v3, v41

    move/from16 v12, v42

    move-object/from16 v9, v45

    move-object v10, v5

    goto/16 :goto_2f

    .line 451
    :cond_42
    :goto_25
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 452
    const/4 v2, 0x2

    if-ge v14, v2, :cond_45

    .line 453
    const/4 v2, 0x0

    :goto_26
    const/16 v3, 0x100

    if-ge v2, v3, :cond_44

    .line 454
    iget-object v3, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->tileMemory:Ljava/util/HashMap;

    add-int v7, v46, v2

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/ArrayList;

    .line 455
    if-eqz v3, :cond_43

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 453
    :cond_43
    add-int/lit8 v2, v2, 0x1

    goto :goto_26

    :cond_44
    move-object/from16 v47, v10

    move-object/from16 v3, v41

    move/from16 v12, v42

    move-object/from16 v9, v45

    goto/16 :goto_2e

    .line 457
    :cond_45
    if-eqz v45, :cond_53

    .line 458
    move-object/from16 v9, v45

    iget-object v2, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonAtlas;->positions:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_27
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_47

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 459
    iget-object v4, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->tileMemory:Ljava/util/HashMap;

    and-int/lit16 v3, v3, 0xff

    add-int v7, v46, v3

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/ArrayList;

    .line 460
    if-eqz v3, :cond_46

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 461
    :cond_46
    goto :goto_27

    .line 462
    :cond_47
    move/from16 v12, v42

    const/4 v2, 0x4

    if-ne v12, v2, :cond_48

    move-wide/from16 v2, v16

    goto :goto_28

    :cond_48
    const-wide/32 v2, 0xca00

    :goto_28
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    move-object/from16 v3, v41

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    .line 463
    if-eqz v2, :cond_52

    iget-object v4, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonAtlas;->positions:Ljava/util/HashMap;

    invoke-virtual {v4}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_29
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_52

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    .line 464
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    and-int/lit16 v6, v6, 0xff

    .line 465
    invoke-static {v2, v6}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->u([BI)I

    move-result v7

    const/16 v8, 0xf

    and-int/2addr v7, v8

    .line 466
    if-nez v7, :cond_49

    goto :goto_29

    .line 467
    :cond_49
    iget-object v13, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->rooms:Ljava/util/HashMap;

    add-int v6, v34, v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v13, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/json/JSONObject;

    .line 468
    if-nez v6, :cond_4a

    goto :goto_29

    .line 469
    :cond_4a
    const-string v13, "layout"

    const-string v15, ""

    invoke-virtual {v6, v13, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 470
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v15

    const/16 v8, 0x160

    if-ge v15, v8, :cond_4b

    goto :goto_29

    .line 471
    :cond_4b
    const-string v8, "tileset"

    const/4 v15, -0x1

    invoke-virtual {v6, v8, v15}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    .line 472
    iget-object v8, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->metatiles:Ljava/util/HashMap;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-virtual {v8, v15}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/graphics/Bitmap;

    .line 473
    if-nez v8, :cond_4c

    .line 474
    iget-object v8, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->assets:Ljava/util/HashMap;

    sget-object v15, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    move-object/from16 v41, v2

    const-string v2, "maps/tilesets/%02x.png"

    .line 475
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v42

    move-object/from16 v45, v4

    filled-new-array/range {v42 .. v42}, [Ljava/lang/Object;

    move-result-object v4

    .line 474
    invoke-static {v15, v2, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v8, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->bitmap([B)Landroid/graphics/Bitmap;

    move-result-object v8

    .line 476
    if-eqz v8, :cond_4d

    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->metatiles:Ljava/util/HashMap;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v4, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2a

    .line 473
    :cond_4c
    move-object/from16 v41, v2

    move-object/from16 v45, v4

    .line 478
    :cond_4d
    :goto_2a
    if-nez v8, :cond_4e

    move-object/from16 v2, v41

    move-object/from16 v4, v45

    goto/16 :goto_29

    .line 479
    :cond_4e
    const/4 v2, 0x0

    :goto_2b
    const/16 v4, 0xb

    if-ge v2, v4, :cond_51

    const/4 v6, 0x0

    :goto_2c
    const/16 v15, 0x10

    if-ge v6, v15, :cond_50

    .line 480
    mul-int/lit8 v15, v2, 0x10

    add-int v31, v15, v6

    .line 481
    const/16 v36, 0x2

    mul-int/lit8 v4, v31, 0x2

    move-object/from16 v47, v10

    add-int/lit8 v10, v4, 0x2

    invoke-virtual {v13, v4, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    const/16 v10, 0x10

    invoke-static {v4, v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v4

    .line 482
    const/16 v10, 0x70

    if-lt v4, v10, :cond_4f

    const/16 v10, 0x77

    if-gt v4, v10, :cond_4f

    and-int/lit8 v4, v4, 0x3

    const/4 v10, 0x1

    shl-int v4, v10, v4

    and-int/2addr v4, v7

    if-eqz v4, :cond_4f

    .line 483
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$TileChange;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, [I

    const/16 v31, 0x0

    aget v10, v10, v31

    mul-int/lit8 v31, v6, 0x10

    add-int v10, v10, v31

    .line 484
    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v31

    check-cast v31, [I

    const/16 v23, 0x1

    aget v31, v31, v23

    add-int v15, v31, v15

    move-object/from16 v31, v5

    const/16 v5, 0xa0

    invoke-direct {v4, v10, v15, v5}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$TileChange;-><init>(III)V

    .line 485
    iput-object v8, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$TileChange;->sheet:Landroid/graphics/Bitmap;

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2d

    .line 482
    :cond_4f
    move-object/from16 v31, v5

    .line 479
    :goto_2d
    add-int/lit8 v6, v6, 0x1

    move-object/from16 v5, v31

    move-object/from16 v10, v47

    const/16 v4, 0xb

    goto :goto_2c

    :cond_50
    move-object/from16 v31, v5

    move-object/from16 v47, v10

    add-int/lit8 v2, v2, 0x1

    goto :goto_2b

    .line 488
    :cond_51
    move-object/from16 v47, v10

    move-object/from16 v2, v41

    move-object/from16 v4, v45

    goto/16 :goto_29

    .line 463
    :cond_52
    move-object/from16 v47, v10

    goto :goto_2e

    .line 457
    :cond_53
    move-object/from16 v47, v10

    move-object/from16 v3, v41

    move/from16 v12, v42

    move-object/from16 v9, v45

    .line 490
    :goto_2e
    move-object v10, v1

    .line 492
    :goto_2f
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    .line 493
    const/4 v1, 0x0

    :goto_30
    const/16 v4, 0x10

    if-ge v1, v4, :cond_6b

    .line 494
    if-nez v1, :cond_54

    move-object/from16 v5, v39

    const-wide/32 v28, 0xd000

    goto :goto_31

    :cond_54
    iget-object v5, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->objectData:Ljava/util/HashMap;

    int-to-long v6, v1

    mul-long v6, v6, v21

    const-wide/32 v28, 0xd000

    add-long v6, v6, v28

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    .line 495
    :goto_31
    if-eqz v5, :cond_6a

    array-length v6, v5

    const/16 v7, 0x100

    if-ge v6, v7, :cond_55

    move-object/from16 v41, v3

    move-object/from16 v45, v9

    move-object/from16 v48, v10

    move/from16 v42, v12

    goto/16 :goto_3c

    .line 496
    :cond_55
    const/4 v6, 0x0

    :goto_32
    const/4 v7, 0x4

    if-ge v6, v7, :cond_69

    .line 497
    mul-int/lit8 v7, v6, 0x40

    .line 498
    if-nez v1, :cond_56

    if-nez v6, :cond_56

    move-object/from16 v41, v3

    move-object/from16 v45, v9

    move-object/from16 v48, v10

    move/from16 v42, v12

    goto/16 :goto_3b

    .line 499
    :cond_56
    invoke-static {v5, v7}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->u([BI)I

    move-result v8

    add-int/lit8 v15, v7, 0x1

    invoke-static {v5, v15}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->u([BI)I

    move-result v15

    add-int/lit8 v4, v7, 0x2

    invoke-static {v5, v4}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->u([BI)I

    move-result v4

    .line 500
    add-int/lit8 v2, v7, 0xd

    invoke-static {v5, v2}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->u([BI)I

    move-result v2

    move-object/from16 v48, v10

    add-int/lit8 v10, v7, 0xb

    invoke-static {v5, v10}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->u([BI)I

    move-result v10

    move/from16 v42, v12

    add-int/lit8 v12, v7, 0x1a

    invoke-static {v5, v12}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->u([BI)I

    move-result v12

    .line 501
    if-eqz v8, :cond_68

    const/16 v8, 0x80

    and-int/2addr v12, v8

    if-nez v12, :cond_57

    move-object/from16 v41, v3

    move-object/from16 v45, v9

    goto/16 :goto_3b

    .line 502
    :cond_57
    invoke-virtual/range {v40 .. v40}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    if-ge v2, v8, :cond_58

    invoke-virtual/range {v40 .. v40}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    if-lt v10, v8, :cond_59

    .line 503
    :cond_58
    const/4 v8, 0x2

    if-ge v14, v8, :cond_67

    sub-int v8, v2, v33

    invoke-static {v8}, Ljava/lang/Math;->abs(I)I

    move-result v8

    const/16 v12, 0x50

    if-gt v8, v12, :cond_67

    sub-int v8, v10, v38

    invoke-static {v8}, Ljava/lang/Math;->abs(I)I

    move-result v8

    const/16 v12, 0x48

    if-le v8, v12, :cond_59

    move-object/from16 v41, v3

    move-object/from16 v45, v9

    goto/16 :goto_3b

    .line 505
    :cond_59
    if-nez v2, :cond_5a

    if-nez v10, :cond_5a

    move-object/from16 v41, v3

    move-object/from16 v45, v9

    goto/16 :goto_3b

    .line 506
    :cond_5a
    const/4 v8, 0x1

    if-ne v6, v8, :cond_5b

    const-string v8, "interaction"

    goto :goto_33

    :cond_5b
    const/4 v8, 0x2

    if-ne v6, v8, :cond_5c

    const-string v8, "enemy"

    goto :goto_33

    :cond_5c
    if-nez v6, :cond_5d

    const-string v8, "item"

    goto :goto_33

    :cond_5d
    const-string v8, "part"

    .line 507
    :goto_33
    nop

    .line 508
    iget-object v12, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->names:Lorg/json/JSONObject;

    if-nez v12, :cond_5e

    move-object/from16 v12, v26

    goto :goto_34

    :cond_5e
    iget-object v12, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->names:Lorg/json/JSONObject;

    invoke-virtual {v12, v8}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v12

    .line 509
    :goto_34
    if-eqz v12, :cond_5f

    move-object/from16 v45, v9

    invoke-static {v15}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v12, v9, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    goto :goto_35

    :cond_5f
    move-object/from16 v45, v9

    .line 510
    :goto_35
    const-string v9, "^(INTERAC|ENEMY|ITEM|TREASURE)_"

    const-string v12, ""

    invoke-virtual {v8, v9, v12}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const/16 v9, 0x5f

    const/16 v12, 0x20

    invoke-virtual {v8, v9, v12}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v8

    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v8, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    .line 511
    const/4 v9, 0x1

    if-ne v6, v9, :cond_60

    const/16 v9, 0x60

    if-ne v15, v9, :cond_60

    add-int/lit8 v8, v7, 0x3

    invoke-static {v5, v8}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->u([BI)I

    move-result v8

    add-int/lit8 v9, v7, 0x30

    .line 512
    invoke-static {v5, v9}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->u([BI)I

    move-result v9

    .line 511
    invoke-static {v8, v9, v11}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->treasureName(IILcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;)Ljava/lang/String;

    move-result-object v8

    move-object/from16 v62, v8

    goto :goto_36

    .line 513
    :cond_60
    move-object/from16 v62, v8

    :goto_36
    if-nez v6, :cond_61

    const/4 v8, 0x6

    if-ge v1, v8, :cond_62

    goto :goto_37

    :cond_61
    const/4 v8, 0x6

    :goto_37
    const/4 v9, 0x1

    if-ne v6, v9, :cond_63

    const/16 v9, 0x60

    if-ne v15, v9, :cond_63

    .line 514
    :cond_62
    const/4 v9, 0x2

    const/16 v57, 0x0

    goto :goto_38

    :cond_63
    const/4 v9, 0x2

    if-ne v6, v9, :cond_64

    move/from16 v57, v9

    goto :goto_38

    :cond_64
    const/16 v57, 0x1

    .line 515
    :goto_38
    if-ne v6, v9, :cond_65

    iget-object v9, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->bossHealth:Lorg/json/JSONObject;

    if-eqz v9, :cond_65

    .line 516
    iget-object v9, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->bossHealth:Lorg/json/JSONObject;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v8, ":"

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    iget-object v12, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->bossHealth:Lorg/json/JSONObject;

    invoke-static {v15}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v11

    move-object/from16 v41, v3

    const/4 v3, 0x0

    invoke-virtual {v12, v11, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v11

    invoke-virtual {v9, v8, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    move/from16 v64, v3

    goto :goto_39

    .line 515
    :cond_65
    move-object/from16 v41, v3

    .line 516
    const/16 v64, 0x0

    .line 517
    :goto_39
    if-lez v64, :cond_66

    add-int/lit8 v7, v7, 0x29

    invoke-static {v5, v7}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->u([BI)I

    move-result v3

    move/from16 v63, v3

    goto :goto_3a

    :cond_66
    const/16 v63, 0x0

    .line 518
    :goto_3a
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;

    move-object/from16 v54, v3

    move/from16 v55, v2

    move/from16 v56, v10

    move/from16 v58, v6

    move/from16 v59, v15

    move/from16 v60, v4

    move/from16 v61, v1

    invoke-direct/range {v54 .. v64}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;-><init>(IIIIIIILjava/lang/String;II)V

    invoke-virtual {v13, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3b

    .line 503
    :cond_67
    move-object/from16 v41, v3

    move-object/from16 v45, v9

    goto :goto_3b

    .line 501
    :cond_68
    move-object/from16 v41, v3

    move-object/from16 v45, v9

    .line 496
    :goto_3b
    add-int/lit8 v6, v6, 0x1

    move-object/from16 v11, p1

    move-object/from16 v3, v41

    move/from16 v12, v42

    move-object/from16 v9, v45

    move-object/from16 v10, v48

    const/16 v4, 0x10

    goto/16 :goto_32

    :cond_69
    move-object/from16 v41, v3

    move-object/from16 v45, v9

    move-object/from16 v48, v10

    move/from16 v42, v12

    goto :goto_3c

    .line 495
    :cond_6a
    move-object/from16 v41, v3

    move-object/from16 v45, v9

    move-object/from16 v48, v10

    move/from16 v42, v12

    .line 493
    :goto_3c
    add-int/lit8 v1, v1, 0x1

    move-object/from16 v11, p1

    move-object/from16 v3, v41

    move/from16 v12, v42

    move-object/from16 v9, v45

    move-object/from16 v10, v48

    goto/16 :goto_30

    .line 521
    :cond_6b
    move-object/from16 v41, v3

    move-object/from16 v45, v9

    move-object/from16 v48, v10

    move/from16 v42, v12

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 522
    const/4 v1, 0x2

    if-ge v14, v1, :cond_72

    .line 523
    if-nez v14, :cond_6c

    const-wide/32 v1, 0xc700

    goto :goto_3d

    :cond_6c
    const-wide/32 v1, 0xc800

    .line 524
    :goto_3d
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    move-object/from16 v4, v41

    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    .line 525
    if-eqz v3, :cond_6e

    array-length v5, v3

    const/16 v6, 0x100

    if-ge v5, v6, :cond_6d

    goto :goto_3e

    :cond_6d
    move-object/from16 v11, p1

    goto :goto_3f

    .line 526
    :cond_6e
    :goto_3e
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 527
    move-object/from16 v11, p1

    iget-object v5, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->pair:Ljava/lang/reflect/Constructor;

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

    .line 528
    iget-object v5, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->read:Ljava/lang/reflect/Method;

    iget-object v6, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->client:Ljava/lang/Object;

    const-wide/16 v7, 0x64

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    filled-new-array {v3, v7}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v5, v6, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map;

    .line 529
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, [B

    .line 531
    :goto_3f
    const/4 v1, 0x0

    :goto_40
    const/16 v2, 0x100

    if-ge v1, v2, :cond_71

    .line 532
    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->chests:Ljava/util/HashMap;

    add-int v7, v46, v1

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    .line 533
    if-eqz v2, :cond_70

    if-eqz v3, :cond_6f

    array-length v5, v3

    if-le v5, v1, :cond_6f

    invoke-static {v3, v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->u([BI)I

    move-result v5

    const/16 v6, 0x20

    and-int/2addr v5, v6

    if-eqz v5, :cond_6f

    goto :goto_42

    .line 534
    :cond_6f
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_41
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_70

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Chest;

    new-instance v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Chest;

    and-int/lit8 v7, v1, 0xf

    const/16 v8, 0xa0

    mul-int/2addr v7, v8

    iget v8, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Chest;->x:I

    add-int v55, v7, v8

    shr-int/lit8 v7, v1, 0x4

    const/16 v8, 0x80

    mul-int/2addr v7, v8

    iget v8, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Chest;->y:I

    add-int v56, v7, v8

    iget-object v7, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Chest;->item:Ljava/lang/String;

    iget-object v8, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Chest;->name:Ljava/lang/String;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Chest;->preview:Landroid/graphics/Bitmap;

    move-object/from16 v54, v6

    move-object/from16 v57, v7

    move-object/from16 v58, v8

    move-object/from16 v59, v5

    invoke-direct/range {v54 .. v59}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Chest;-><init>(IILjava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    invoke-virtual {v10, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_41

    .line 531
    :cond_70
    :goto_42
    add-int/lit8 v1, v1, 0x1

    goto :goto_40

    .line 537
    :cond_71
    move/from16 v12, v42

    move-object/from16 v9, v45

    move/from16 v8, v53

    goto/16 :goto_48

    :cond_72
    move-object/from16 v11, p1

    move-object/from16 v4, v41

    if-eqz v45, :cond_78

    .line 538
    move/from16 v12, v42

    const/4 v1, 0x4

    if-ne v12, v1, :cond_73

    const/16 v1, 0xc9

    goto :goto_43

    :cond_73
    const/16 v1, 0xca

    .line 539
    :goto_43
    int-to-long v1, v1

    const/16 v3, 0x8

    shl-long/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v4, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    .line 540
    move-object/from16 v9, v45

    iget-object v2, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonAtlas;->positions:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_44
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_77

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 541
    and-int/lit16 v5, v3, 0xff

    .line 542
    if-eqz v1, :cond_74

    invoke-static {v1, v5}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->u([BI)I

    move-result v6

    const/16 v7, 0x20

    and-int/2addr v6, v7

    if-eqz v6, :cond_74

    goto :goto_44

    .line 543
    :cond_74
    iget-object v6, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->chests:Ljava/util/HashMap;

    add-int v5, v34, v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/ArrayList;

    .line 544
    if-nez v5, :cond_75

    goto :goto_44

    .line 545
    :cond_75
    iget-object v6, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonAtlas;->positions:Ljava/util/HashMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [I

    .line 546
    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_45
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_76

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Chest;

    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Chest;

    const/4 v8, 0x0

    aget v15, v3, v8

    iget v8, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Chest;->x:I

    add-int v55, v15, v8

    const/4 v8, 0x1

    aget v15, v3, v8

    iget v8, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Chest;->y:I

    add-int v56, v15, v8

    iget-object v8, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Chest;->item:Ljava/lang/String;

    iget-object v15, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Chest;->name:Ljava/lang/String;

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Chest;->preview:Landroid/graphics/Bitmap;

    move-object/from16 v54, v7

    move-object/from16 v57, v8

    move-object/from16 v58, v15

    move-object/from16 v59, v6

    invoke-direct/range {v54 .. v59}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Chest;-><init>(IILjava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    invoke-virtual {v10, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_45

    .line 549
    :cond_76
    goto :goto_44

    .line 550
    :cond_77
    move/from16 v8, v53

    goto :goto_48

    .line 551
    :cond_78
    move/from16 v12, v42

    move-object/from16 v9, v45

    iget-object v1, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->chests:Ljava/util/HashMap;

    invoke-static/range {v27 .. v27}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    .line 552
    if-eqz v1, :cond_7b

    .line 553
    const/4 v2, 0x4

    if-ne v12, v2, :cond_79

    const/16 v2, 0xc9

    goto :goto_46

    :cond_79
    const/16 v2, 0xca

    .line 554
    :goto_46
    int-to-long v2, v2

    const/16 v5, 0x8

    shl-long/2addr v2, v5

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v4, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    .line 555
    if-eqz v2, :cond_7a

    move/from16 v8, v53

    invoke-static {v2, v8}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->u([BI)I

    move-result v2

    const/16 v3, 0x20

    and-int/2addr v2, v3

    if-nez v2, :cond_7c

    goto :goto_47

    :cond_7a
    move/from16 v8, v53

    :goto_47
    invoke-virtual {v10, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto :goto_48

    .line 552
    :cond_7b
    move/from16 v8, v53

    .line 558
    :cond_7c
    :goto_48
    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    .line 559
    const/4 v7, 0x2

    if-ge v14, v7, :cond_80

    .line 560
    iget-object v1, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->roomFlags:[[B

    aget-object v1, v1, v14

    .line 561
    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->hearts:[Ljava/util/ArrayList;

    aget-object v2, v2, v14

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_7d
    :goto_49
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Heart;

    .line 562
    if-eqz v1, :cond_7e

    iget v4, v3, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Heart;->room:I

    invoke-static {v1, v4}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->u([BI)I

    move-result v4

    const/16 v5, 0x20

    and-int/2addr v4, v5

    if-nez v4, :cond_7d

    :cond_7e
    invoke-virtual {v15, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_49

    .line 563
    :cond_7f
    goto/16 :goto_52

    :cond_80
    if-eqz v9, :cond_86

    .line 564
    const/4 v1, 0x4

    if-ne v12, v1, :cond_81

    goto :goto_4a

    :cond_81
    const-wide/32 v16, 0xca00

    :goto_4a
    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v4, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    .line 565
    iget-object v2, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonAtlas;->positions:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_4b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_85

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 566
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    and-int/lit16 v4, v4, 0xff

    .line 567
    if-eqz v1, :cond_82

    invoke-static {v1, v4}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->u([BI)I

    move-result v5

    const/16 v6, 0x20

    and-int/2addr v5, v6

    if-eqz v5, :cond_82

    goto :goto_4b

    .line 568
    :cond_82
    iget-object v5, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->hearts:[Ljava/util/ArrayList;

    aget-object v5, v5, v12

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_4c
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_84

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Heart;

    iget v7, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Heart;->room:I

    if-ne v7, v4, :cond_83

    .line 569
    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Heart;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v16

    check-cast v16, [I

    const/16 v17, 0x0

    aget v16, v16, v17

    move-object/from16 v17, v1

    iget v1, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Heart;->x:I

    add-int v1, v16, v1

    .line 570
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v16

    check-cast v16, [I

    const/16 v18, 0x1

    aget v16, v16, v18

    iget v6, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Heart;->y:I

    add-int v6, v16, v6

    invoke-direct {v7, v4, v1, v6}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Heart;-><init>(III)V

    .line 569
    invoke-virtual {v15, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4d

    .line 568
    :cond_83
    move-object/from16 v17, v1

    :goto_4d
    move-object/from16 v1, v17

    const/4 v7, 0x2

    goto :goto_4c

    .line 571
    :cond_84
    move-object/from16 v17, v1

    const/4 v7, 0x2

    goto :goto_4b

    .line 572
    :cond_85
    goto :goto_52

    .line 573
    :cond_86
    const/4 v1, 0x4

    if-lt v12, v1, :cond_88

    if-ne v12, v1, :cond_87

    goto :goto_4e

    :cond_87
    const-wide/32 v16, 0xca00

    :goto_4e
    invoke-static/range {v16 .. v17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v4, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    goto :goto_4f

    :cond_88
    move-object/from16 v1, v26

    .line 574
    :goto_4f
    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->hearts:[Ljava/util/ArrayList;

    aget-object v2, v2, v12

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_89
    :goto_50
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_8c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Heart;

    iget v4, v3, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Heart;->room:I

    if-ne v4, v8, :cond_8b

    if-eqz v1, :cond_8a

    .line 575
    invoke-static {v1, v8}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->u([BI)I

    move-result v4

    const/16 v5, 0x20

    and-int/2addr v4, v5

    if-nez v4, :cond_89

    goto :goto_51

    .line 574
    :cond_8a
    const/16 v5, 0x20

    .line 575
    :goto_51
    invoke-virtual {v15, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_50

    .line 574
    :cond_8b
    const/16 v5, 0x20

    goto :goto_50

    .line 577
    :cond_8c
    :goto_52
    const/16 v1, 0x32

    move-object/from16 v6, v39

    invoke-static {v6, v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->u([BI)I

    move-result v16

    .line 578
    iget-object v1, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->linkFrames:Ljava/util/HashMap;

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    .line 579
    if-nez v1, :cond_8e

    .line 580
    iget-object v1, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->assets:Ljava/util/HashMap;

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v3, "maps/link_frame_%03d.png"

    .line 581
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    .line 580
    invoke-static {v2, v3, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->bitmap([B)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 582
    if-eqz v1, :cond_8d

    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->linkFrames:Ljava/util/HashMap;

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 584
    :cond_8d
    move-object/from16 v17, v1

    goto :goto_53

    .line 579
    :cond_8e
    move-object/from16 v17, v1

    .line 584
    :goto_53
    new-instance v18, Ljava/util/ArrayList;

    invoke-direct/range {v18 .. v18}, Ljava/util/ArrayList;-><init>()V

    .line 585
    nop

    .line 586
    invoke-virtual/range {v40 .. v40}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    invoke-virtual/range {v40 .. v40}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v19

    .line 585
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v20, v38

    const/16 v5, 0xf

    move-object v3, v6

    move/from16 v4, v33

    move v6, v5

    move/from16 v5, v20

    move/from16 v42, v12

    move v12, v6

    move/from16 v6, v16

    const/16 v21, 0x2

    move v12, v8

    move/from16 v8, v19

    move-object/from16 v19, v15

    move-object v15, v9

    move/from16 v65, v21

    move-object/from16 v21, v10

    move/from16 v10, v65

    move-object/from16 v9, v18

    invoke-direct/range {v1 .. v9}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->spriteSnapshot(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;[BIIIIILjava/util/ArrayList;)Ljava/util/ArrayList;

    move-result-object v1

    .line 587
    if-ge v14, v10, :cond_90

    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->portals:[Ljava/util/ArrayList;

    aget-object v2, v2, v14

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_8f
    :goto_54
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_90

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Portal;

    iget v4, v3, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Portal;->room:I

    if-ne v4, v12, :cond_8f

    .line 588
    iget v4, v3, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Portal;->x:I

    and-int/lit8 v5, v12, 0xf

    const/16 v6, 0xa0

    mul-int/2addr v5, v6

    sub-int/2addr v4, v5

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Portal;->y:I

    shr-int/lit8 v5, v12, 0x4

    const/16 v6, 0x80

    mul-int/2addr v5, v6

    sub-int/2addr v3, v5

    .line 589
    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$$ExternalSyntheticLambda2;

    invoke-direct {v5, v4, v3}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$$ExternalSyntheticLambda2;-><init>(II)V

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->removeIf(Ljava/util/function/Predicate;)Z

    goto :goto_54

    .line 592
    :cond_90
    if-nez v14, :cond_91

    const/16 v2, 0x38

    if-ne v12, v2, :cond_91

    invoke-static {v11, v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->rememberTree(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;Ljava/util/ArrayList;)V

    .line 593
    :cond_91
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 594
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 595
    if-lt v14, v10, :cond_92

    if-eqz v15, :cond_aa

    .line 596
    :cond_92
    if-ge v14, v10, :cond_93

    move v4, v14

    goto :goto_55

    :cond_93
    move/from16 v4, v42

    .line 597
    :goto_55
    iget-object v5, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->objectData:Ljava/util/HashMap;

    invoke-virtual {v5}, Ljava/util/HashMap;->size()I

    move-result v5

    const/16 v6, 0xf

    if-ne v5, v6, :cond_94

    .line 598
    invoke-static {v11, v4, v12, v13, v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->rememberActors(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;IILjava/util/ArrayList;Ljava/util/ArrayList;)V

    .line 599
    :cond_94
    iget-object v5, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->enemyPreviews:[Ljava/util/ArrayList;

    aget-object v5, v5, v4

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_56
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_99

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$EnemyPreview;

    .line 600
    iget v7, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$EnemyPreview;->room:I

    if-eq v7, v12, :cond_98

    iget-object v7, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->remembered:Ljava/util/HashMap;

    mul-int/lit16 v8, v4, 0x100

    iget v9, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$EnemyPreview;->room:I

    add-int/2addr v8, v9

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_95

    goto :goto_56

    .line 601
    :cond_95
    if-eqz v15, :cond_97

    .line 602
    iget v7, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$EnemyPreview;->room:I

    invoke-virtual {v15, v7}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonAtlas;->roomPosition(I)[I

    move-result-object v7

    .line 603
    if-eqz v7, :cond_96

    new-instance v8, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$EnemyPreview;

    iget v9, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$EnemyPreview;->room:I

    const/16 v22, 0x0

    aget v24, v7, v22

    iget v10, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$EnemyPreview;->x:I

    add-int v10, v24, v10

    const/16 v22, 0x1

    aget v7, v7, v22

    move-object/from16 v22, v5

    iget v5, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$EnemyPreview;->y:I

    add-int/2addr v7, v5

    iget-object v5, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$EnemyPreview;->icon:Landroid/graphics/Bitmap;

    invoke-direct {v8, v9, v10, v7, v5}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$EnemyPreview;-><init>(IIILandroid/graphics/Bitmap;)V

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_57

    :cond_96
    move-object/from16 v22, v5

    goto :goto_57

    .line 605
    :cond_97
    move-object/from16 v22, v5

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_57
    nop

    .line 606
    move-object/from16 v5, v22

    const/4 v10, 0x2

    goto :goto_56

    .line 600
    :cond_98
    move-object/from16 v22, v5

    const/4 v10, 0x2

    goto :goto_56

    .line 607
    :cond_99
    iget-object v5, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->npcPreviews:[Ljava/util/ArrayList;

    aget-object v5, v5, v4

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_58
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_9e

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$EnemyPreview;

    .line 608
    iget v7, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$EnemyPreview;->room:I

    if-eq v7, v12, :cond_9d

    iget-object v7, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->remembered:Ljava/util/HashMap;

    mul-int/lit16 v8, v4, 0x100

    iget v9, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$EnemyPreview;->room:I

    add-int/2addr v8, v9

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_9a

    goto :goto_58

    .line 609
    :cond_9a
    if-eqz v15, :cond_9c

    .line 610
    iget v7, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$EnemyPreview;->room:I

    invoke-virtual {v15, v7}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonAtlas;->roomPosition(I)[I

    move-result-object v7

    .line 611
    if-eqz v7, :cond_9b

    new-instance v8, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$EnemyPreview;

    iget v9, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$EnemyPreview;->room:I

    const/4 v10, 0x0

    aget v22, v7, v10

    iget v10, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$EnemyPreview;->x:I

    add-int v10, v22, v10

    const/16 v22, 0x1

    aget v7, v7, v22

    move-object/from16 v22, v5

    iget v5, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$EnemyPreview;->y:I

    add-int/2addr v7, v5

    iget-object v5, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$EnemyPreview;->icon:Landroid/graphics/Bitmap;

    invoke-direct {v8, v9, v10, v7, v5}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$EnemyPreview;-><init>(IIILandroid/graphics/Bitmap;)V

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_59

    :cond_9b
    move-object/from16 v22, v5

    goto :goto_59

    .line 613
    :cond_9c
    move-object/from16 v22, v5

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_59
    nop

    .line 614
    move-object/from16 v5, v22

    goto :goto_58

    .line 608
    :cond_9d
    move-object/from16 v22, v5

    goto :goto_58

    .line 615
    :cond_9e
    iget-object v5, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->randomEnemyPreviews:[Ljava/util/ArrayList;

    aget-object v5, v5, v4

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_5a
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_a1

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$EnemyPreview;

    .line 616
    if-eqz v15, :cond_a0

    .line 617
    iget v7, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$EnemyPreview;->room:I

    invoke-virtual {v15, v7}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonAtlas;->roomPosition(I)[I

    move-result-object v7

    .line 618
    if-eqz v7, :cond_9f

    new-instance v8, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$EnemyPreview;

    iget v9, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$EnemyPreview;->room:I

    const/4 v10, 0x0

    aget v22, v7, v10

    iget v10, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$EnemyPreview;->x:I

    add-int v10, v22, v10

    const/16 v22, 0x1

    aget v7, v7, v22

    move-object/from16 v22, v5

    iget v5, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$EnemyPreview;->y:I

    add-int/2addr v7, v5

    iget-object v5, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$EnemyPreview;->icon:Landroid/graphics/Bitmap;

    invoke-direct {v8, v9, v10, v7, v5}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$EnemyPreview;-><init>(IIILandroid/graphics/Bitmap;)V

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5b

    :cond_9f
    move-object/from16 v22, v5

    goto :goto_5b

    .line 620
    :cond_a0
    move-object/from16 v22, v5

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_5b
    nop

    .line 621
    move-object/from16 v5, v22

    goto :goto_5a

    .line 622
    :cond_a1
    const/4 v6, 0x0

    :goto_5c
    const/16 v5, 0x100

    if-ge v6, v5, :cond_a9

    .line 623
    if-ne v6, v12, :cond_a2

    move/from16 v22, v4

    goto/16 :goto_61

    .line 624
    :cond_a2
    mul-int/lit16 v7, v4, 0x100

    add-int/2addr v7, v6

    .line 625
    iget-object v8, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->remembered:Ljava/util/HashMap;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v8, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/ArrayList;

    .line 626
    if-nez v7, :cond_a3

    move/from16 v22, v4

    goto :goto_61

    .line 627
    :cond_a3
    if-nez v15, :cond_a4

    move-object/from16 v8, v26

    goto :goto_5d

    :cond_a4
    invoke-virtual {v15, v6}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonAtlas;->roomPosition(I)[I

    move-result-object v8

    .line 628
    :goto_5d
    if-eqz v15, :cond_a5

    if-nez v8, :cond_a5

    move/from16 v22, v4

    goto :goto_61

    .line 629
    :cond_a5
    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_5e
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_a8

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ActorMemory;

    .line 630
    new-instance v10, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ProjectedActor;

    .line 631
    if-nez v8, :cond_a6

    and-int/lit8 v5, v6, 0xf

    move/from16 v22, v4

    const/16 v4, 0xa0

    mul-int/2addr v5, v4

    goto :goto_5f

    :cond_a6
    move/from16 v22, v4

    const/16 v4, 0xa0

    const/4 v5, 0x0

    aget v24, v8, v5

    move/from16 v5, v24

    :goto_5f
    iget v4, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ActorMemory;->x:I

    add-int/2addr v5, v4

    .line 632
    if-nez v8, :cond_a7

    shr-int/lit8 v4, v6, 0x4

    move-object/from16 v24, v7

    const/16 v7, 0x80

    mul-int/2addr v4, v7

    goto :goto_60

    :cond_a7
    move-object/from16 v24, v7

    const/16 v7, 0x80

    const/4 v4, 0x1

    aget v25, v8, v4

    move/from16 v4, v25

    :goto_60
    iget v7, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ActorMemory;->y:I

    add-int/2addr v4, v7

    iget-object v7, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ActorMemory;->frames:Ljava/util/ArrayList;

    iget-object v9, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ActorMemory;->icon:Landroid/graphics/Bitmap;

    invoke-direct {v10, v5, v4, v7, v9}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ProjectedActor;-><init>(IILjava/util/ArrayList;Landroid/graphics/Bitmap;)V

    .line 630
    invoke-virtual {v2, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 634
    move/from16 v4, v22

    move-object/from16 v7, v24

    const/16 v5, 0x100

    goto :goto_5e

    .line 629
    :cond_a8
    move/from16 v22, v4

    .line 622
    :goto_61
    add-int/lit8 v6, v6, 0x1

    move/from16 v4, v22

    goto/16 :goto_5c

    .line 636
    :cond_a9
    if-nez v14, :cond_aa

    const/16 v4, 0x38

    if-eq v12, v4, :cond_aa

    iget-object v4, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->treeFrames:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_aa

    .line 637
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ProjectedActor;

    iget-object v5, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->treeFrames:Ljava/util/ArrayList;

    const/16 v6, 0x500

    const/16 v7, 0x180

    invoke-direct {v4, v6, v7, v5}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ProjectedActor;-><init>(IILjava/util/ArrayList;)V

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 639
    :cond_aa
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    .line 640
    if-eqz v49, :cond_ab

    move-object/from16 v38, v49

    goto :goto_62

    :cond_ab
    move-object/from16 v38, v40

    .line 641
    :goto_62
    const/4 v5, 0x2

    if-ge v14, v5, :cond_ac

    iget-object v5, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->seedTrees:[Ljava/util/ArrayList;

    aget-object v5, v5, v14

    goto :goto_63

    :cond_ac
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v5

    .line 642
    :goto_63
    if-nez v14, :cond_ad

    iget-object v6, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->treeOverlay:Landroid/graphics/Bitmap;

    move-object/from16 v49, v6

    goto :goto_64

    :cond_ad
    move-object/from16 v49, v26

    :goto_64
    const/4 v6, 0x2

    if-ge v14, v6, :cond_ae

    iget-object v6, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->roomFlags:[[B

    aget-object v6, v6, v14

    move-object/from16 v50, v6

    goto :goto_65

    :cond_ae
    move-object/from16 v50, v26

    :goto_65
    if-eqz v15, :cond_af

    const/16 v53, 0x1

    goto :goto_66

    :cond_af
    const/16 v53, 0x0

    :goto_66
    move-object/from16 v30, v4

    move/from16 v31, v14

    move/from16 v32, v12

    move/from16 v34, v20

    move/from16 v36, v16

    move-object/from16 v37, v17

    move-object/from16 v39, v13

    move-object/from16 v40, v21

    move-object/from16 v41, v19

    move-object/from16 v42, v1

    move-object/from16 v43, v18

    move-object/from16 v44, v2

    move-object/from16 v45, v3

    move-object/from16 v46, v47

    move-object/from16 v47, v48

    move-object/from16 v48, v5

    invoke-direct/range {v30 .. v53}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;-><init>(IIIIIILandroid/graphics/Bitmap;Landroid/graphics/Bitmap;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/graphics/Bitmap;Ljava/util/ArrayList;Ljava/util/List;Landroid/graphics/Bitmap;[BIIZ)V

    .line 644
    iput-object v4, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    .line 645
    iget-object v1, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->queued:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v1

    if-eqz v1, :cond_b0

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$$ExternalSyntheticLambda3;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3

    move-object/from16 v2, p0

    :try_start_6
    invoke-direct {v1, v2, v11}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$$ExternalSyntheticLambda3;-><init>(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;)V

    invoke-virtual {v2, v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->postOnAnimation(Ljava/lang/Runnable;)V

    goto :goto_6a

    :cond_b0
    move-object/from16 v2, p0

    goto :goto_6a

    .line 331
    :cond_b1
    move-object v2, v10

    :goto_67
    return-void

    .line 329
    :cond_b2
    move-object v2, v10

    :goto_68
    return-void

    .line 325
    :cond_b3
    move-object v2, v10

    .line 327
    :goto_69
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$$ExternalSyntheticLambda0;

    invoke-direct {v1, v2, v11}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;)V

    invoke-virtual {v2, v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->post(Ljava/lang/Runnable;)Z
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_4

    return-void

    .line 649
    :catch_4
    move-exception v0

    goto :goto_6a

    :catch_5
    move-exception v0

    move-object v2, v10

    :goto_6a
    nop

    .line 650
    return-void

    .line 304
    :cond_b4
    move-object v2, v10

    :goto_6b
    return-void
.end method

.method private static rememberActors(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;IILjava/util/ArrayList;Ljava/util/ArrayList;)V
    .locals 28
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;",
            "II",
            "Ljava/util/ArrayList<",
            "Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;",
            ">;",
            "Ljava/util/ArrayList<",
            "Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;",
            ">;)V"
        }
    .end annotation

    .line 768
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    mul-int/lit16 v3, v1, 0x100

    add-int/2addr v3, v2

    .line 769
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->placements:Ljava/util/HashMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/ArrayList;

    .line 770
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 771
    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V

    .line 772
    invoke-virtual/range {p3 .. p3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_0
    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    const/4 v12, 0x1

    const/4 v13, 0x4

    if-eqz v8, :cond_d

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;

    .line 773
    iget v14, v8, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->sourceKind:I

    const/4 v15, 0x3

    if-ne v14, v15, :cond_1

    goto :goto_0

    .line 774
    :cond_1
    iget v14, v8, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->x:I

    if-lt v1, v13, :cond_2

    const/16 v11, 0x100

    goto :goto_1

    :cond_2
    const/16 v11, 0xa0

    :goto_1
    if-ge v14, v11, :cond_c

    iget v11, v8, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->y:I

    if-lt v1, v13, :cond_3

    const/16 v10, 0xb0

    goto :goto_2

    :cond_3
    const/16 v10, 0x80

    :goto_2
    if-lt v11, v10, :cond_4

    goto :goto_0

    .line 775
    :cond_4
    iget v10, v8, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->sourceKind:I

    if-nez v10, :cond_5

    const-string v10, "heart piece"

    iget-object v11, v8, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->name:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_5

    goto :goto_0

    .line 776
    :cond_5
    if-nez v1, :cond_6

    const/16 v10, 0x38

    if-ne v2, v10, :cond_6

    iget v10, v8, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->sourceKind:I

    if-ne v10, v12, :cond_6

    iget v10, v8, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->id:I

    const/16 v11, 0x86

    if-eq v10, v11, :cond_0

    iget v10, v8, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->id:I

    const/16 v11, 0x87

    if-ne v10, v11, :cond_6

    .line 777
    goto :goto_0

    .line 778
    :cond_6
    iget v10, v8, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->sourceKind:I

    if-ne v10, v12, :cond_7

    iget v10, v8, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->id:I

    invoke-static {v10}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->visiblePlacement(I)Z

    move-result v10

    if-nez v10, :cond_7

    goto :goto_0

    .line 779
    :cond_7
    nop

    .line 780
    if-eqz v4, :cond_a

    iget v10, v8, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->id:I

    invoke-static {v10}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->npcCharacter(I)Z

    move-result v10

    if-nez v10, :cond_a

    iget v10, v8, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->id:I

    invoke-static {v10}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->mobileCharacter(I)Z

    move-result v10

    if-nez v10, :cond_a

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_3
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_a

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Placement;

    .line 781
    iget v14, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Placement;->kind:I

    iget v15, v8, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->sourceKind:I

    if-ne v14, v15, :cond_9

    iget v14, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Placement;->id:I

    iget v15, v8, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->id:I

    if-ne v14, v15, :cond_9

    iget v14, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Placement;->subId:I

    iget v15, v8, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->subId:I

    if-ne v14, v15, :cond_9

    iget v14, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Placement;->x:I

    iget v15, v8, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->x:I

    sub-int/2addr v14, v15

    .line 783
    invoke-static {v14}, Ljava/lang/Math;->abs(I)I

    move-result v14

    if-gt v14, v13, :cond_8

    iget v14, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Placement;->y:I

    iget v15, v8, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->y:I

    sub-int/2addr v14, v15

    invoke-static {v14}, Ljava/lang/Math;->abs(I)I

    move-result v14

    if-gt v14, v13, :cond_8

    .line 784
    new-instance v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;

    iget v10, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Placement;->x:I

    iget v11, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Placement;->y:I

    iget v13, v8, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->kind:I

    iget v14, v8, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->sourceKind:I

    iget v15, v8, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->id:I

    iget v12, v8, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->subId:I

    move-object/from16 v26, v4

    iget v4, v8, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->slot:I

    move-object/from16 v27, v7

    iget-object v7, v8, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->name:Ljava/lang/String;

    iget v2, v8, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->health:I

    iget v1, v8, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->maxHealth:I

    move/from16 v20, v15

    move-object v15, v9

    move/from16 v16, v10

    move/from16 v17, v11

    move/from16 v18, v13

    move/from16 v19, v14

    move/from16 v21, v12

    move/from16 v22, v4

    move-object/from16 v23, v7

    move/from16 v24, v2

    move/from16 v25, v1

    invoke-direct/range {v15 .. v25}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;-><init>(IIIIIIILjava/lang/String;II)V

    invoke-virtual {v5, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 786
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->slotKey()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v6, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    const/4 v9, 0x1

    goto :goto_5

    .line 783
    :cond_8
    move-object/from16 v26, v4

    move-object/from16 v27, v7

    goto :goto_4

    .line 781
    :cond_9
    move-object/from16 v26, v4

    move-object/from16 v27, v7

    :goto_4
    move/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v4, v26

    move-object/from16 v7, v27

    const/4 v12, 0x1

    goto/16 :goto_3

    .line 780
    :cond_a
    move-object/from16 v26, v4

    move-object/from16 v27, v7

    .line 788
    const/4 v9, 0x0

    :goto_5
    if-nez v9, :cond_b

    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 789
    :cond_b
    move/from16 v1, p1

    move/from16 v2, p2

    move-object/from16 v4, v26

    move-object/from16 v7, v27

    goto/16 :goto_0

    .line 774
    :cond_c
    move-object/from16 v26, v4

    move-object/from16 v27, v7

    move/from16 v1, p1

    move/from16 v2, p2

    goto/16 :goto_0

    .line 790
    :cond_d
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->remembered:Ljava/util/HashMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    .line 791
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 792
    if-eqz v1, :cond_e

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ActorMemory;

    invoke-virtual {v4}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ActorMemory;->slotKey()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v2, v7, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_6

    .line 793
    :cond_e
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 794
    invoke-virtual/range {p4 .. p4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_7
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_13

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;

    .line 795
    nop

    .line 796
    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v8

    const/4 v12, 0x0

    const/16 v14, 0x144

    :goto_8
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_10

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;

    .line 797
    iget v10, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;->x:I

    add-int/2addr v10, v13

    iget v11, v15, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->x:I

    sub-int/2addr v10, v11

    iget v11, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;->y:I

    add-int/lit8 v11, v11, 0x8

    iget v9, v15, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->y:I

    sub-int/2addr v11, v9

    .line 798
    mul-int/2addr v10, v10

    mul-int/2addr v11, v11

    add-int/2addr v10, v11

    .line 799
    if-ge v10, v14, :cond_f

    move v14, v10

    move-object v12, v15

    .line 800
    :cond_f
    goto :goto_8

    .line 801
    :cond_10
    if-eqz v12, :cond_12

    .line 802
    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->slotKey()I

    move-result v8

    .line 803
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v1, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/ArrayList;

    .line 804
    if-nez v9, :cond_11

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v1, v8, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 805
    :cond_11
    new-instance v8, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;

    iget v10, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;->x:I

    iget v11, v12, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->x:I

    sub-int/2addr v10, v11

    iget v11, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;->y:I

    iget v12, v12, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->y:I

    sub-int/2addr v11, v12

    iget-object v7, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;->image:Landroid/graphics/Bitmap;

    invoke-direct {v8, v10, v11, v7}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;-><init>(IILandroid/graphics/Bitmap;)V

    invoke-virtual {v9, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 807
    :cond_12
    goto :goto_7

    .line 808
    :cond_13
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 809
    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_9
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_24

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;

    .line 810
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->slotKey()I

    move-result v8

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v8

    const/4 v9, 0x1

    .line 811
    xor-int/2addr v8, v9

    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->slotKey()I

    move-result v9

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v2, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ActorMemory;

    .line 812
    if-eqz v9, :cond_14

    iget v10, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ActorMemory;->id:I

    iget v11, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->id:I

    if-ne v10, v11, :cond_14

    iget v10, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ActorMemory;->subId:I

    iget v11, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->subId:I

    if-ne v10, v11, :cond_14

    iget-boolean v10, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ActorMemory;->dynamic:Z

    if-eq v10, v8, :cond_15

    .line 814
    :cond_14
    new-instance v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ActorMemory;

    iget v10, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->x:I

    iget v11, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->y:I

    iget v12, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->sourceKind:I

    iget v14, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->id:I

    iget v15, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->subId:I

    iget v13, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->slot:I

    move-object/from16 v19, v9

    move/from16 v20, v10

    move/from16 v21, v11

    move/from16 v22, v12

    move/from16 v23, v14

    move/from16 v24, v15

    move/from16 v25, v13

    move/from16 v26, v8

    invoke-direct/range {v19 .. v26}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ActorMemory;-><init>(IIIIIIZ)V

    .line 816
    :cond_15
    iget v10, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->x:I

    iput v10, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ActorMemory;->x:I

    iget v10, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->y:I

    iput v10, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ActorMemory;->y:I

    .line 817
    iget v10, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->sourceKind:I

    const/4 v11, 0x1

    if-ne v10, v11, :cond_16

    .line 818
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->actorIcons:Ljava/util/HashMap;

    iget v11, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->id:I

    shl-int/lit8 v11, v11, 0x8

    iget v12, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->subId:I

    or-int/2addr v11, v12

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/graphics/Bitmap;

    iput-object v10, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ActorMemory;->icon:Landroid/graphics/Bitmap;

    goto :goto_a

    .line 819
    :cond_16
    iget v10, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->sourceKind:I

    if-nez v10, :cond_17

    .line 820
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->itemIcons:Ljava/util/HashMap;

    iget-object v11, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->name:Ljava/lang/String;

    invoke-static {v11}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->itemIconKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/graphics/Bitmap;

    iput-object v10, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ActorMemory;->icon:Landroid/graphics/Bitmap;

    .line 822
    :cond_17
    :goto_a
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->slotKey()I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v1, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/ArrayList;

    .line 823
    if-eqz v7, :cond_19

    invoke-virtual {v7}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_19

    invoke-virtual {v9, v7}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ActorMemory;->hasFrame(Ljava/util/ArrayList;)Z

    move-result v10

    if-nez v10, :cond_19

    .line 824
    iget-object v10, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ActorMemory;->frames:Ljava/util/ArrayList;

    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v10

    const/4 v11, 0x4

    if-ne v10, v11, :cond_18

    iget-object v10, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ActorMemory;->frames:Ljava/util/ArrayList;

    const/4 v11, 0x0

    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_b

    :cond_18
    const/4 v11, 0x0

    .line 825
    :goto_b
    iget-object v10, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ActorMemory;->frames:Ljava/util/ArrayList;

    invoke-virtual {v10, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_c

    .line 823
    :cond_19
    const/4 v11, 0x0

    .line 827
    :goto_c
    iget-object v7, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ActorMemory;->frames:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_1b

    iget-object v7, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ActorMemory;->icon:Landroid/graphics/Bitmap;

    if-eqz v7, :cond_1a

    goto :goto_d

    :cond_1a
    move/from16 v8, p1

    move-object/from16 v19, v1

    const/16 v1, 0x80

    const/16 v17, 0x4

    goto/16 :goto_11

    .line 828
    :cond_1b
    :goto_d
    if-eqz v8, :cond_22

    const/4 v7, 0x2

    move/from16 v8, p1

    if-ge v8, v7, :cond_23

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->remembered:Ljava/util/HashMap;

    invoke-virtual {v7}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_e
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_23

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    .line 829
    if-ne v10, v3, :cond_1c

    goto :goto_e

    .line 830
    :cond_1c
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->remembered:Ljava/util/HashMap;

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/ArrayList;

    .line 831
    if-nez v12, :cond_1d

    goto :goto_e

    .line 832
    :cond_1d
    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    move-result v13

    const/4 v14, 0x1

    sub-int/2addr v13, v14

    :goto_f
    if-ltz v13, :cond_21

    .line 833
    invoke-virtual {v12, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ActorMemory;

    .line 834
    iget-boolean v11, v15, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ActorMemory;->dynamic:Z

    if-eqz v11, :cond_1f

    iget v11, v15, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ActorMemory;->kind:I

    iget v14, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ActorMemory;->kind:I

    if-ne v11, v14, :cond_1f

    iget v11, v15, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ActorMemory;->id:I

    iget v14, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ActorMemory;->id:I

    if-ne v11, v14, :cond_1f

    iget v11, v15, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ActorMemory;->subId:I

    iget v14, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ActorMemory;->subId:I

    if-ne v11, v14, :cond_1f

    iget v11, v15, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ActorMemory;->slot:I

    iget v14, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ActorMemory;->slot:I

    if-ne v11, v14, :cond_1f

    shr-int/lit8 v11, v10, 0x8

    if-ne v11, v8, :cond_1f

    and-int/lit8 v11, v10, 0xf

    const/16 v14, 0xa0

    mul-int/2addr v11, v14

    iget v14, v15, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ActorMemory;->x:I

    add-int/2addr v11, v14

    and-int/lit8 v14, p2, 0xf

    move-object/from16 v19, v1

    const/16 v1, 0xa0

    mul-int/2addr v14, v1

    sub-int/2addr v11, v14

    iget v14, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ActorMemory;->x:I

    sub-int/2addr v11, v14

    .line 837
    invoke-static {v11}, Ljava/lang/Math;->abs(I)I

    move-result v11

    const/16 v14, 0x20

    if-gt v11, v14, :cond_1e

    and-int/lit16 v11, v10, 0xff

    const/16 v17, 0x4

    shr-int/lit8 v11, v11, 0x4

    const/16 v1, 0x80

    mul-int/2addr v11, v1

    iget v15, v15, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ActorMemory;->y:I

    add-int/2addr v11, v15

    shr-int/lit8 v15, p2, 0x4

    mul-int/2addr v15, v1

    sub-int/2addr v11, v15

    iget v15, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ActorMemory;->y:I

    sub-int/2addr v11, v15

    .line 838
    invoke-static {v11}, Ljava/lang/Math;->abs(I)I

    move-result v11

    if-gt v11, v14, :cond_20

    .line 839
    invoke-virtual {v12, v13}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_10

    .line 837
    :cond_1e
    const/16 v1, 0x80

    const/16 v17, 0x4

    goto :goto_10

    .line 834
    :cond_1f
    move-object/from16 v19, v1

    const/16 v1, 0x80

    const/16 v17, 0x4

    .line 832
    :cond_20
    :goto_10
    add-int/lit8 v13, v13, -0x1

    move-object/from16 v1, v19

    const/4 v11, 0x0

    const/4 v14, 0x1

    goto :goto_f

    .line 841
    :cond_21
    move-object/from16 v19, v1

    const/16 v1, 0x80

    const/16 v17, 0x4

    move-object/from16 v1, v19

    const/4 v11, 0x0

    goto/16 :goto_e

    .line 828
    :cond_22
    move/from16 v8, p1

    :cond_23
    move-object/from16 v19, v1

    const/16 v1, 0x80

    const/16 v17, 0x4

    .line 842
    invoke-virtual {v4, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 844
    :goto_11
    move/from16 v13, v17

    move-object/from16 v1, v19

    goto/16 :goto_9

    .line 845
    :cond_24
    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->remembered:Ljava/util/HashMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 846
    return-void
.end method

.method private static rememberTree(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;Ljava/util/ArrayList;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;",
            "Ljava/util/ArrayList<",
            "Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;",
            ">;)V"
        }
    .end annotation

    .line 909
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 910
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;->x:I

    const/16 v3, 0x14

    if-lt v2, v3, :cond_0

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;->x:I

    const/16 v3, 0x8c

    if-ge v2, v3, :cond_0

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;->y:I

    if-ltz v2, :cond_0

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;->y:I

    const/16 v3, 0x78

    if-ge v2, v3, :cond_0

    .line 911
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 910
    :cond_0
    goto :goto_0

    .line 912
    :cond_1
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/16 v1, 0x8

    if-ge p1, v1, :cond_2

    return-void

    .line 913
    :cond_2
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->treeFrames:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_8

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    .line 914
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-eq v3, v4, :cond_3

    goto :goto_1

    .line 915
    :cond_3
    nop

    .line 916
    move v3, v2

    :goto_2
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_5

    .line 917
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;

    .line 918
    iget v6, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;->x:I

    iget v7, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;->x:I

    if-ne v6, v7, :cond_6

    iget v6, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;->y:I

    iget v7, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;->y:I

    if-ne v6, v7, :cond_6

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;->image:Landroid/graphics/Bitmap;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;->image:Landroid/graphics/Bitmap;

    if-eq v4, v5, :cond_4

    goto :goto_3

    .line 916
    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_5
    const/4 v2, 0x1

    .line 920
    :cond_6
    :goto_3
    if-eqz v2, :cond_7

    return-void

    .line 921
    :cond_7
    goto :goto_1

    .line 922
    :cond_8
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->treeFrames:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/4 v1, 0x4

    if-ne p1, v1, :cond_9

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->treeFrames:Ljava/util/ArrayList;

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 923
    :cond_9
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->treeFrames:Ljava/util/ArrayList;

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 924
    return-void
.end method

.method private scale()F
    .locals 4

    .line 1030
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    const/high16 v1, 0x3f800000    # 1.0f

    if-nez v0, :cond_0

    return v1

    .line 1031
    :cond_0
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->mapTop()F

    move-result v2

    sub-float/2addr v0, v2

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 1032
    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->dungeonFit:Z

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->map:Landroid/graphics/Bitmap;

    .line 1033
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v0, v2

    .line 1032
    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const v1, 0x3f6b851f    # 0.92f

    mul-float/2addr v0, v1

    return v0

    .line 1034
    :cond_1
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x43f00000    # 480.0f

    div-float/2addr v1, v2

    const/high16 v2, 0x43c00000    # 384.0f

    div-float v2, v0, v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->roomZoom:F

    mul-float/2addr v1, v2

    .line 1035
    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->manualZoom:Z

    if-nez v2, :cond_2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v1

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->getWidth()I

    move-result v3

    int-to-float v3, v3

    cmpg-float v2, v2, v3

    if-gtz v2, :cond_2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->map:Landroid/graphics/Bitmap;

    .line 1036
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v1

    cmpg-float v2, v2, v0

    if-gtz v2, :cond_2

    .line 1037
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v0, v2

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    return v0

    .line 1038
    :cond_2
    return v1
.end method

.method private showItemAt(FF)Z
    .locals 16

    .line 1286
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    const/4 v2, 0x0

    if-eqz v1, :cond_11

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->mapTop()F

    move-result v1

    cmpg-float v1, p2, v1

    if-gez v1, :cond_0

    goto/16 :goto_8

    .line 1287
    :cond_0
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->scale()F

    move-result v1

    const/high16 v3, 0x41e00000    # 28.0f

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->dp(F)F

    move-result v4

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->dp(F)F

    move-result v3

    mul-float/2addr v4, v3

    .line 1288
    nop

    .line 1289
    nop

    .line 1290
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;

    .line 1291
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->chests:Ljava/util/ArrayList;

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

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Chest;

    .line 1292
    iget v10, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panX:F

    iget v11, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Chest;->x:I

    int-to-float v11, v11

    mul-float/2addr v11, v1

    add-float/2addr v10, v11

    iget v11, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panY:F

    iget v12, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Chest;->y:I

    int-to-float v12, v12

    mul-float/2addr v12, v1

    add-float/2addr v11, v12

    .line 1293
    sub-float v10, p1, v10

    mul-float/2addr v10, v10

    sub-float v11, p2, v11

    mul-float/2addr v11, v11

    add-float/2addr v10, v11

    .line 1294
    cmpg-float v11, v10, v4

    if-gez v11, :cond_2

    iget-object v7, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Chest;->name:Ljava/lang/String;

    .line 1295
    if-nez v3, :cond_1

    move-object v8, v6

    goto :goto_1

    :cond_1
    iget-object v4, v3, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->itemIcons:Ljava/util/HashMap;

    iget-object v8, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Chest;->item:Ljava/lang/String;

    invoke-static {v8}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->iconKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/Bitmap;

    move-object v8, v4

    :goto_1
    move v4, v10

    .line 1296
    :cond_2
    goto :goto_0

    .line 1297
    :cond_3
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->worldX:I

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget v9, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->x:I

    sub-int/2addr v5, v9

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget v9, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->worldY:I

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget v10, v10, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->y:I

    sub-int/2addr v9, v10

    .line 1298
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget-object v10, v10, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->actors:Ljava/util/ArrayList;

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

    check-cast v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;

    .line 1299
    iget v13, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->kind:I

    if-nez v13, :cond_4

    iget v13, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->sourceKind:I

    if-ne v13, v12, :cond_5

    iget v12, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->id:I

    const/16 v13, 0x60

    if-ne v12, v13, :cond_5

    goto :goto_2

    .line 1300
    :cond_5
    iget v12, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panX:F

    iget v13, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->x:I

    add-int/2addr v13, v5

    int-to-float v13, v13

    mul-float/2addr v13, v1

    add-float/2addr v12, v13

    iget v13, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panY:F

    iget v14, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->y:I

    add-int/2addr v14, v9

    int-to-float v14, v14

    mul-float/2addr v14, v1

    add-float/2addr v13, v14

    .line 1301
    sub-float v12, p1, v12

    mul-float/2addr v12, v12

    sub-float v13, p2, v13

    mul-float/2addr v13, v13

    add-float/2addr v12, v13

    .line 1302
    cmpg-float v13, v12, v4

    if-gez v13, :cond_9

    .line 1303
    iget-object v4, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->name:Ljava/lang/String;

    .line 1304
    if-nez v3, :cond_6

    move-object v7, v6

    goto :goto_3

    :cond_6
    iget-object v7, v3, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->itemIcons:Ljava/util/HashMap;

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->itemIconKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/graphics/Bitmap;

    .line 1305
    :goto_3
    if-nez v7, :cond_8

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget-object v8, v8, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->sprites:Ljava/util/ArrayList;

    invoke-virtual {v8}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_7
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_8

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;

    .line 1306
    iget v14, v13, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;->x:I

    add-int/lit8 v14, v14, 0x4

    iget v15, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->x:I

    sub-int/2addr v14, v15

    invoke-static {v14}, Ljava/lang/Math;->abs(I)I

    move-result v14

    const/16 v15, 0xc

    if-ge v14, v15, :cond_7

    iget v14, v13, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;->y:I

    add-int/lit8 v14, v14, 0x8

    iget v15, v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->y:I

    sub-int/2addr v14, v15

    invoke-static {v14}, Ljava/lang/Math;->abs(I)I

    move-result v14

    const/16 v15, 0xe

    if-ge v14, v15, :cond_7

    .line 1307
    iget-object v7, v13, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;->image:Landroid/graphics/Bitmap;

    move-object v8, v7

    move-object v7, v4

    move v4, v12

    goto :goto_4

    .line 1310
    :cond_8
    move-object v8, v7

    move-object v7, v4

    move v4, v12

    :cond_9
    :goto_4
    goto/16 :goto_2

    .line 1311
    :cond_a
    if-eqz v3, :cond_c

    .line 1312
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->hearts:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_5
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_c

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Heart;

    .line 1313
    iget v9, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panX:F

    iget v10, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Heart;->x:I

    int-to-float v10, v10

    mul-float/2addr v10, v1

    add-float/2addr v9, v10

    iget v10, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panY:F

    iget v6, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Heart;->y:I

    int-to-float v6, v6

    mul-float/2addr v6, v1

    add-float/2addr v10, v6

    .line 1314
    sub-float v6, p1, v9

    mul-float/2addr v6, v6

    sub-float v9, p2, v10

    mul-float/2addr v9, v9

    add-float/2addr v6, v9

    .line 1315
    cmpg-float v9, v6, v4

    if-gez v9, :cond_b

    .line 1316
    iget-object v4, v3, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->itemIcons:Ljava/util/HashMap;

    const-string v7, "heart_piece"

    invoke-virtual {v4, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/Bitmap;

    const-string v7, "Heart Piece"

    move-object v8, v4

    move v4, v6

    .line 1317
    :cond_b
    goto :goto_5

    .line 1318
    :cond_c
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->seedTrees:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_6
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_e

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$SeedTree;

    .line 1319
    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panX:F

    iget v9, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$SeedTree;->x:I

    int-to-float v9, v9

    mul-float/2addr v9, v1

    add-float/2addr v6, v9

    iget v9, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panY:F

    iget v10, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$SeedTree;->y:I

    int-to-float v10, v10

    mul-float/2addr v10, v1

    add-float/2addr v9, v10

    .line 1320
    sub-float v6, p1, v6

    mul-float/2addr v6, v6

    sub-float v9, p2, v9

    mul-float/2addr v9, v9

    add-float/2addr v6, v9

    .line 1321
    cmpg-float v9, v6, v4

    if-gez v9, :cond_d

    iget-object v4, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$SeedTree;->name:Ljava/lang/String;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$SeedTree;->icon:Landroid/graphics/Bitmap;

    move-object v7, v4

    move-object v8, v5

    move v4, v6

    .line 1322
    :cond_d
    goto :goto_6

    .line 1323
    :cond_e
    if-nez v7, :cond_f

    return v2

    .line 1324
    :cond_f
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_10

    const-string v1, "Item"

    goto :goto_7

    :cond_10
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
    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->itemPopupName:Ljava/lang/String;

    .line 1325
    iput-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->itemPopupIcon:Landroid/graphics/Bitmap;

    .line 1326
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    const-wide/16 v3, 0x9c4

    add-long/2addr v1, v3

    iput-wide v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->itemPopupExpires:J

    .line 1327
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->invalidate()V

    invoke-virtual {v0, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->postInvalidateDelayed(J)V

    .line 1328
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->performClick()Z

    return v12

    .line 1286
    :cond_11
    :goto_8
    return v2
.end method

.method private static signed(I)I
    .locals 1

    .line 926
    const/16 v0, 0x80

    if-ge p0, v0, :cond_0

    goto :goto_0

    :cond_0
    add-int/lit16 p0, p0, -0x100

    :goto_0
    return p0
.end method

.method private spriteSnapshot(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;[BIIIIILjava/util/ArrayList;)Ljava/util/ArrayList;
    .locals 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;",
            "[BIIIII",
            "Ljava/util/ArrayList<",
            "Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;",
            ">;)",
            "Ljava/util/ArrayList<",
            "Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;",
            ">;"
        }
    .end annotation

    .line 655
    move-object/from16 v0, p1

    move/from16 v1, p6

    move/from16 v2, p7

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 657
    :try_start_0
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 658
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->pair:Ljava/lang/reflect/Constructor;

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

    .line 659
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->pair:Ljava/lang/reflect/Constructor;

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

    .line 660
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->read:Ljava/lang/reflect/Method;

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->client:Ljava/lang/Object;

    const-wide/16 v13, 0xb4

    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    filled-new-array {v4, v15}, [Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v5, v8, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map;

    .line 661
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

    .line 662
    if-eqz v5, :cond_22

    array-length v6, v5

    if-lt v6, v9, :cond_22

    if-eqz v4, :cond_22

    array-length v6, v4

    if-ge v6, v12, :cond_0

    move-object v2, v3

    goto/16 :goto_18

    .line 663
    :cond_0
    nop

    .line 664
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->linkOamAnchors:Lorg/json/JSONArray;

    if-nez v6, :cond_1

    const/4 v6, 0x0

    goto :goto_0

    :cond_1
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->linkOamAnchors:Lorg/json/JSONArray;

    move/from16 v7, p5

    invoke-virtual {v6, v7}, Lorg/json/JSONArray;->optJSONArray(I)Lorg/json/JSONArray;

    move-result-object v6

    .line 665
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

    .line 666
    const/16 v14, 0x1d

    move-object/from16 v8, p2

    invoke-static {v8, v14}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->u([BI)I

    move-result v8

    invoke-virtual {v6, v10}, Lorg/json/JSONArray;->optInt(I)I

    move-result v14

    add-int/2addr v8, v14

    and-int/lit16 v8, v8, 0xff

    .line 667
    const/4 v14, 0x0

    :goto_1
    if-ge v14, v7, :cond_4

    .line 668
    mul-int/lit8 v10, v14, 0x4

    invoke-static {v5, v10}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->u([BI)I

    move-result v7

    add-int/lit8 v11, v10, 0x1

    invoke-static {v5, v11}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->u([BI)I

    move-result v11

    .line 669
    if-lt v7, v15, :cond_3

    if-ge v7, v9, :cond_3

    if-eqz v11, :cond_3

    add-int/lit8 v9, v10, 0x3

    invoke-static {v5, v9}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->u([BI)I

    move-result v9

    and-int/2addr v9, v12

    if-eqz v9, :cond_3

    add-int/lit8 v10, v10, 0x2

    invoke-static {v5, v10}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->u([BI)I

    move-result v9

    if-eq v9, v8, :cond_2

    goto :goto_2

    .line 670
    :cond_2
    sub-int v11, v11, p3

    invoke-virtual {v6, v13}, Lorg/json/JSONArray;->optInt(I)I

    move-result v8

    invoke-static {v8}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->signed(I)I

    move-result v8

    sub-int/2addr v11, v8

    .line 671
    sub-int v7, v7, p4

    const/4 v8, 0x0

    invoke-virtual {v6, v8}, Lorg/json/JSONArray;->optInt(I)I

    move-result v6

    invoke-static {v6}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->signed(I)I

    move-result v6

    sub-int/2addr v7, v6

    .line 672
    goto :goto_3

    .line 667
    :cond_3
    :goto_2
    add-int/lit8 v14, v14, 0x1

    const/16 v7, 0x28

    const/16 v9, 0xa0

    const/4 v10, 0x2

    goto :goto_1

    .line 675
    :cond_4
    move v7, v15

    const/4 v11, 0x0

    :goto_3
    new-instance v6, Ljava/util/TreeSet;

    invoke-direct {v6}, Ljava/util/TreeSet;-><init>()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3

    .line 676
    const/4 v8, 0x0

    :goto_4
    const/16 v9, 0x28

    if-ge v8, v9, :cond_7

    .line 677
    mul-int/lit8 v9, v8, 0x4

    :try_start_1
    invoke-static {v5, v9}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->u([BI)I

    move-result v10

    add-int/lit8 v14, v9, 0x1

    invoke-static {v5, v14}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->u([BI)I

    move-result v14

    add-int/lit8 v12, v9, 0x3

    invoke-static {v5, v12}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->u([BI)I

    move-result v12
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 678
    add-int/lit8 v19, v14, -0x8

    sub-int v13, v19, v11

    add-int/lit8 v19, v10, -0x10

    move-object/from16 v21, v3

    sub-int v3, v19, v7

    .line 679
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

    .line 680
    goto :goto_5

    .line 681
    :cond_5
    add-int/lit8 v9, v9, 0x2

    :try_start_2
    invoke-static {v5, v9}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->u([BI)I

    move-result v3

    and-int/lit16 v3, v3, 0xfe

    const/16 v9, 0x10

    div-int/2addr v3, v9

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v6, v3}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    .line 676
    :cond_6
    :goto_5
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v3, v21

    const/16 v12, 0x8

    const/4 v13, 0x1

    const/16 v15, 0x10

    goto :goto_4

    .line 743
    :catch_0
    move-exception v0

    move-object/from16 v21, v3

    goto/16 :goto_17

    .line 683
    :cond_7
    move-object/from16 v21, v3

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 684
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 685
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

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->spritePages:Ljava/util/HashMap;

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_8

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v12

    const/4 v13, 0x3

    if-ge v12, v13, :cond_8

    .line 686
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 687
    :cond_9
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9, v6}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 688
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

    .line 689
    iget v10, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->pageCursor:I

    add-int/2addr v10, v6

    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v13

    rem-int/2addr v10, v13

    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    .line 690
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-virtual {v8, v13}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_a

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 688
    :cond_a
    add-int/lit8 v6, v6, 0x1

    goto :goto_7

    .line 692
    :cond_b
    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->pageCursor:I

    const/4 v9, 0x1

    add-int/2addr v6, v9

    iput v6, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->pageCursor:I

    .line 693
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

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->pair:Ljava/lang/reflect/Constructor;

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

    .line 694
    :cond_c
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_e

    .line 695
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->read:Ljava/lang/reflect/Method;

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->client:Ljava/lang/Object;

    const-wide/16 v9, 0xb4

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    filled-new-array {v3, v6}, [Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    .line 696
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

    .line 697
    if-eqz v6, :cond_d

    array-length v8, v6

    const/16 v9, 0x100

    if-ne v8, v9, :cond_d

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->spritePages:Ljava/util/HashMap;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v8, v3, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_9

    .line 699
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

    .line 700
    move v3, v8

    :goto_a
    const/16 v6, 0x8

    if-ge v3, v6, :cond_10

    const/4 v9, 0x1

    :goto_b
    if-ge v9, v1, :cond_f

    .line 701
    aget-object v6, v2, v3

    mul-int/lit8 v10, v3, 0x8

    mul-int/lit8 v12, v9, 0x2

    add-int/2addr v10, v12

    invoke-static {v4, v10}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->gbcColor([BI)I

    move-result v10

    aput v10, v6, v9

    .line 700
    add-int/lit8 v9, v9, 0x1

    goto :goto_b

    :cond_f
    add-int/lit8 v3, v3, 0x1

    goto :goto_a

    .line 702
    :cond_10
    move v3, v8

    :goto_c
    const/16 v4, 0x28

    if-ge v3, v4, :cond_21

    .line 703
    mul-int/lit8 v6, v3, 0x4

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->u([BI)I

    move-result v9

    add-int/lit8 v10, v6, 0x1

    invoke-static {v5, v10}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->u([BI)I

    move-result v10

    add-int/lit8 v12, v6, 0x3

    invoke-static {v5, v12}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->u([BI)I

    move-result v12

    .line 704
    add-int/lit8 v13, v10, -0x8

    sub-int/2addr v13, v11

    add-int/lit8 v14, v9, -0x10

    sub-int/2addr v14, v7

    .line 705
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

    .line 706
    move-object/from16 p4, v2

    move-object/from16 v16, v5

    move-object/from16 v2, v21

    const/16 v6, 0x8

    const/16 v8, 0x10

    const/16 v9, 0x100

    const/16 v18, 0x2

    const/16 v20, 0x1

    goto/16 :goto_16

    .line 707
    :cond_11
    add-int/lit8 v6, v6, 0x2

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->u([BI)I

    move-result v6

    and-int/lit16 v6, v6, 0xfe

    div-int/lit8 v16, v6, 0x10

    .line 708
    and-int/lit8 v17, v12, 0x8

    if-eqz v17, :cond_14

    .line 709
    const/16 v4, 0x52

    if-lt v6, v4, :cond_13

    const/16 v4, 0x68

    if-gt v6, v4, :cond_13

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->swordTiles:Landroid/graphics/Bitmap;

    if-eqz v4, :cond_13

    .line 710
    and-int/lit8 v4, v12, 0x7

    aget-object v4, v2, v4

    invoke-static {v0, v6, v12, v4}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->swordSprite(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;II[I)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 711
    if-eqz v4, :cond_12

    new-instance v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;

    invoke-direct {v6, v13, v14, v4}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;-><init>(IILandroid/graphics/Bitmap;)V

    move-object/from16 v4, p8

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_d

    :cond_12
    move-object/from16 v4, p8

    .line 712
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

    .line 709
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

    .line 715
    :cond_14
    move-object/from16 v4, p8

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->spritePages:Ljava/util/HashMap;

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-virtual {v8, v15}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [B

    .line 716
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

    .line 717
    :cond_15
    move-object/from16 p4, v2

    int-to-long v1, v6

    and-int/lit8 v15, v12, 0x67

    move-object/from16 v16, v5

    int-to-long v4, v15

    const/16 v15, 0x8

    shl-long/2addr v4, v15

    or-long/2addr v1, v4

    .line 718
    const/4 v4, 0x0

    :goto_e
    const-wide v22, 0x100000001b3L

    const/16 v5, 0x10

    if-ge v4, v5, :cond_16

    .line 719
    rem-int/lit8 v15, v6, 0x10

    div-int/lit8 v17, v4, 0x8

    add-int v15, v15, v17

    mul-int/2addr v15, v5

    rem-int/lit8 v5, v4, 0x8

    const/16 v17, 0x2

    mul-int/lit8 v5, v5, 0x2

    add-int/2addr v15, v5

    .line 720
    mul-long v1, v1, v22

    invoke-static {v8, v15}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->u([BI)I

    move-result v5

    int-to-long v9, v5

    xor-long/2addr v1, v9

    .line 721
    mul-long v1, v1, v22

    add-int/lit8 v15, v15, 0x1

    invoke-static {v8, v15}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->u([BI)I

    move-result v5

    int-to-long v9, v5

    xor-long/2addr v1, v9

    .line 718
    add-int/lit8 v4, v4, 0x1

    move/from16 v9, p6

    move/from16 v10, p7

    goto :goto_e

    .line 723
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

    .line 724
    :cond_17
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->spriteImages:Ljava/util/HashMap;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/Bitmap;

    .line 725
    if-nez v4, :cond_1e

    .line 726
    const/16 v4, 0x80

    new-array v4, v4, [I

    .line 727
    const/4 v5, 0x0

    :goto_10
    const/16 v9, 0x10

    if-ge v5, v9, :cond_1c

    .line 728
    and-int/lit8 v9, v12, 0x40

    if-eqz v9, :cond_18

    rsub-int/lit8 v9, v5, 0xf

    goto :goto_11

    :cond_18
    move v9, v5

    .line 729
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

    .line 730
    invoke-static {v8, v10}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->u([BI)I

    move-result v9

    add-int/lit8 v10, v10, 0x1

    invoke-static {v8, v10}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->u([BI)I

    move-result v10

    .line 731
    const/4 v15, 0x0

    :goto_12
    move/from16 v17, v6

    const/16 v6, 0x8

    if-ge v15, v6, :cond_1b

    .line 732
    and-int/lit8 v6, v12, 0x20

    if-eqz v6, :cond_19

    move v6, v15

    goto :goto_13

    :cond_19
    rsub-int/lit8 v6, v15, 0x7

    .line 733
    :goto_13
    shr-int v22, v10, v6

    const/16 v20, 0x1

    and-int/lit8 v22, v22, 0x1

    const/16 v18, 0x2

    mul-int/lit8 v22, v22, 0x2

    shr-int v6, v9, v6

    and-int/lit8 v6, v6, 0x1

    add-int v22, v22, v6

    .line 734
    if-eqz v22, :cond_1a

    mul-int/lit8 v6, v5, 0x8

    add-int/2addr v6, v15

    and-int/lit8 v23, v12, 0x7

    aget-object v23, p4, v23

    aget v22, v23, v22

    aput v22, v4, v6

    .line 731
    :cond_1a
    add-int/lit8 v15, v15, 0x1

    move/from16 v6, v17

    goto :goto_12

    .line 727
    :cond_1b
    const/16 v18, 0x2

    const/16 v20, 0x1

    add-int/lit8 v5, v5, 0x1

    move/from16 v6, v17

    goto :goto_10

    .line 737
    :cond_1c
    const/16 v18, 0x2

    const/16 v20, 0x1

    sget-object v5, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v6, 0x8

    const/16 v8, 0x10

    invoke-static {v4, v6, v8, v5}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 738
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->spriteImages:Ljava/util/HashMap;

    invoke-virtual {v5}, Ljava/util/HashMap;->size()I

    move-result v5

    const/16 v9, 0x100

    if-lt v5, v9, :cond_1d

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->spriteImages:Ljava/util/HashMap;

    invoke-virtual {v5}, Ljava/util/HashMap;->clear()V

    .line 739
    :cond_1d
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->spriteImages:Ljava/util/HashMap;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v5, v1, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_14

    .line 725
    :cond_1e
    const/16 v6, 0x8

    const/16 v8, 0x10

    const/16 v9, 0x100

    const/16 v18, 0x2

    const/16 v20, 0x1

    .line 741
    :goto_14
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;

    invoke-direct {v1, v13, v14, v4}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;-><init>(IILandroid/graphics/Bitmap;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    move-object/from16 v2, v21

    :try_start_3
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    goto :goto_16

    .line 743
    :catch_1
    move-exception v0

    goto :goto_19

    .line 705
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

    .line 702
    :goto_16
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v21, v2

    move-object/from16 v5, v16

    const/4 v1, 0x4

    const/4 v8, 0x0

    move-object/from16 v2, p4

    goto/16 :goto_c

    .line 743
    :cond_21
    :goto_17
    move-object/from16 v2, v21

    goto :goto_19

    :catch_2
    move-exception v0

    goto :goto_17

    .line 662
    :cond_22
    move-object v2, v3

    :goto_18
    return-object v2

    .line 743
    :catch_3
    move-exception v0

    move-object v2, v3

    .line 744
    :goto_19
    return-object v2
.end method

.method private static swordSprite(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;II[I)Landroid/graphics/Bitmap;
    .locals 10

    .line 748
    const-wide/high16 v0, -0x8000000000000000L

    int-to-long v2, p1

    or-long/2addr v0, v2

    and-int/lit8 v2, p2, 0x67

    int-to-long v2, v2

    const/16 v4, 0x8

    shl-long/2addr v2, v4

    or-long/2addr v0, v2

    .line 749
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

    .line 750
    :cond_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->spriteImages:Ljava/util/HashMap;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Bitmap;

    .line 751
    if-eqz v2, :cond_1

    return-object v2

    .line 752
    :cond_1
    const/16 v2, 0x80

    new-array v2, v2, [I

    .line 753
    add-int/lit8 p1, p1, -0x52

    div-int/lit8 p1, p1, 0x2

    mul-int/2addr p1, v4

    .line 754
    const/4 v3, 0x0

    move v5, v3

    :goto_1
    const/16 v6, 0x10

    if-ge v5, v6, :cond_6

    move v6, v3

    :goto_2
    if-ge v6, v4, :cond_5

    .line 755
    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->swordTiles:Landroid/graphics/Bitmap;

    and-int/lit8 v8, p2, 0x20

    if-eqz v8, :cond_2

    rsub-int/lit8 v8, v6, 0x7

    goto :goto_3

    :cond_2
    move v8, v6

    :goto_3
    add-int/2addr v8, p1

    .line 756
    and-int/lit8 v9, p2, 0x40

    if-eqz v9, :cond_3

    rsub-int/lit8 v9, v5, 0xf

    goto :goto_4

    :cond_3
    move v9, v5

    .line 755
    :goto_4
    invoke-virtual {v7, v8, v9}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v7

    .line 757
    invoke-static {v7}, Landroid/graphics/Color;->red(I)I

    move-result v7

    div-int/lit8 v7, v7, 0x55

    .line 758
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

    .line 754
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_5
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 760
    :cond_6
    sget-object p1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v2, v4, v6, p1}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 761
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->spriteImages:Ljava/util/HashMap;

    invoke-virtual {p2}, Ljava/util/HashMap;->size()I

    move-result p2

    const/16 p3, 0x100

    if-lt p2, p3, :cond_7

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->spriteImages:Ljava/util/HashMap;

    invoke-virtual {p2}, Ljava/util/HashMap;->clear()V

    .line 762
    :cond_7
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->spriteImages:Ljava/util/HashMap;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-virtual {p0, p2, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 763
    return-object p1
.end method

.method private static treasureName(IILcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;)Ljava/lang/String;
    .locals 3

    .line 248
    iget-object v0, p2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->treasureNames:Lorg/json/JSONObject;

    const-string v1, ""

    if-eqz v0, :cond_0

    .line 249
    iget-object p2, p2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->treasureNames:Lorg/json/JSONObject;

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

    .line 250
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_0

    return-object p1

    .line 252
    :cond_0
    sparse-switch p0, :sswitch_data_0

    .line 268
    return-object v1

    .line 267
    :sswitch_0
    const-string p0, "slate"

    return-object p0

    .line 266
    :sswitch_1
    const-string p0, "mermaid suit"

    return-object p0

    .line 265
    :sswitch_2
    const-string p0, "gasha seed"

    return-object p0

    .line 264
    :sswitch_3
    const-string p0, "map"

    return-object p0

    .line 263
    :sswitch_4
    const-string p0, "compass"

    return-object p0

    .line 262
    :sswitch_5
    const-string p0, "boss key"

    return-object p0

    .line 261
    :sswitch_6
    const-string p0, "small key"

    return-object p0

    .line 260
    :sswitch_7
    const-string p0, "ring"

    return-object p0

    .line 259
    :sswitch_8
    const-string p0, "heart piece"

    return-object p0

    .line 258
    :sswitch_9
    const-string p0, "rupees"

    return-object p0

    .line 257
    :sswitch_a
    const-string p0, "bracelet"

    return-object p0

    .line 256
    :sswitch_b
    const-string p0, "shooter"

    return-object p0

    .line 255
    :sswitch_c
    const-string p0, "switch hook"

    return-object p0

    .line 254
    :sswitch_d
    const-string p0, "cane of somaria"

    return-object p0

    .line 253
    :sswitch_e
    const-string p0, "bombs"

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        0x3 -> :sswitch_e
        0x4 -> :sswitch_d
        0xa -> :sswitch_c
        0xf -> :sswitch_b
        0x16 -> :sswitch_a
        0x28 -> :sswitch_9
        0x2b -> :sswitch_8
        0x2d -> :sswitch_7
        0x30 -> :sswitch_6
        0x31 -> :sswitch_5
        0x32 -> :sswitch_4
        0x33 -> :sswitch_3
        0x34 -> :sswitch_2
        0x4a -> :sswitch_1
        0x4b -> :sswitch_0
    .end sparse-switch
.end method

.method private static u([BI)I
    .locals 0

    .line 245
    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    return p0
.end method

.method private static visiblePlacement(I)Z
    .locals 1

    .line 300
    const/16 v0, 0x60

    if-eq p0, v0, :cond_0

    const/16 v0, 0x86

    if-eq p0, v0, :cond_0

    const/16 v0, 0x87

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

    .line 1338
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->detected:Z

    return v0
.end method

.method public hudTelemetry()Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;
    .locals 11

    .line 1342
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->message:Ljava/lang/String;

    new-array v6, v1, [Z

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v7

    const-string v4, ""

    const-string v5, ""

    move-object v2, v0

    invoke-direct/range {v2 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[ZLjava/util/List;)V

    return-object v0

    .line 1343
    :cond_0
    nop

    .line 1344
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->actors:Ljava/util/ArrayList;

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

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;

    .line 1345
    iget v6, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->sourceKind:I

    if-ne v6, v5, :cond_1

    iget v5, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->id:I

    const/16 v6, 0x60

    if-ne v5, v6, :cond_1

    goto :goto_0

    .line 1346
    :cond_1
    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->kind:I

    if-nez v4, :cond_2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    add-int/lit8 v3, v3, 0x1

    .line 1347
    :goto_1
    goto :goto_0

    .line 1348
    :cond_3
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->chests:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/2addr v2, v0

    .line 1349
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->group:I

    if-nez v0, :cond_4

    const-string v0, "Present"

    goto :goto_2

    :cond_4
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->group:I

    if-ne v0, v5, :cond_5

    const-string v0, "Past"

    goto :goto_2

    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Interior "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->group:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1350
    :goto_2
    new-instance v10, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->message:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " Room "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget v6, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->room:I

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

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->x:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "  Y "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->y:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    new-array v8, v1, [Z

    .line 1351
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v9

    move-object v4, v10

    invoke-direct/range {v4 .. v9}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[ZLjava/util/List;)V

    .line 1350
    return-object v10
.end method

.method synthetic lambda$onAttachedToWindow$0$com-chimeragaming-pixelnavigator-games-zeldaoracleages-OracleAgesTrackingView(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;)V
    .locals 0

    .line 232
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->poll(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;)V

    return-void
.end method

.method synthetic lambda$onAttachedToWindow$1$com-chimeragaming-pixelnavigator-games-zeldaoracleages-OracleAgesTrackingView(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;)V
    .locals 1

    .line 233
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;

    if-ne v0, p1, :cond_0

    const-string p1, "Oracle maps unavailable"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->invalidate()V

    :cond_0
    return-void
.end method

.method synthetic lambda$onAttachedToWindow$2$com-chimeragaming-pixelnavigator-games-zeldaoracleages-OracleAgesTrackingView(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;)V
    .locals 32

    .line 92
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v0, "subId"

    const-string v3, "item"

    const-string v4, "kind"

    const/16 v5, 0xa

    :try_start_0
    invoke-static {v5}, Landroid/os/Process;->setThreadPriority(I)V

    .line 93
    new-instance v6, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->getContext()Landroid/content/Context;

    move-result-object v7

    const-string v8, "games/zelda_oracle_of_ages/maps/oracle_of_ages_maps_usa.zip"

    invoke-direct {v6, v7, v8}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;-><init>(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 94
    const/16 v7, 0x2000

    :try_start_1
    new-array v7, v7, [B

    .line 95
    :goto_0
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v8

    const/4 v9, -0x1

    const/4 v10, 0x0

    if-eqz v8, :cond_2

    .line 96
    invoke-virtual {v8}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v11

    const-string v12, "maps/"

    invoke-virtual {v11, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_0

    goto :goto_0

    .line 97
    :cond_0
    new-instance v11, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v11}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 98
    :goto_1
    invoke-virtual {v6, v7}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->read([B)I

    move-result v12

    if-eq v12, v9, :cond_1

    invoke-virtual {v11, v7, v10, v12}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_1

    .line 99
    :cond_1
    iget-object v9, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->assets:Ljava/util/HashMap;

    invoke-virtual {v8}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v11}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v10

    invoke-virtual {v9, v8, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 100
    goto :goto_0

    .line 101
    :cond_2
    :try_start_2
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->close()V

    .line 102
    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->assets:Ljava/util/HashMap;

    const-string v7, "maps/catalog.json"

    invoke-virtual {v6, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    .line 103
    if-eqz v6, :cond_2d

    .line 104
    new-instance v7, Lorg/json/JSONObject;

    new-instance v8, Ljava/lang/String;

    const-string v11, "UTF-8"

    invoke-direct {v8, v6, v11}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v7, v8}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 105
    const-string v6, "rooms"

    invoke-virtual {v7, v6}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    .line 106
    move v8, v10

    :goto_2
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v11
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    const-string v12, "room"

    const-string v13, "group"

    if-ge v8, v11, :cond_3

    .line 107
    :try_start_3
    invoke-virtual {v6, v8}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v11

    .line 108
    iget-object v14, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->rooms:Ljava/util/HashMap;

    invoke-virtual {v11, v13}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v13

    mul-int/lit16 v13, v13, 0x100

    invoke-virtual {v11, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v12

    add-int/2addr v13, v12

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v14, v12, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 106
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    .line 110
    :cond_3
    const-string v6, "chests"

    invoke-virtual {v7, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    .line 111
    const-string v8, "name"

    const-string v14, "y"

    const-string v15, "x"

    if-eqz v6, :cond_8

    move v5, v10

    :goto_3
    :try_start_4
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v11

    if-ge v5, v11, :cond_8

    .line 112
    invoke-virtual {v6, v5}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v11

    .line 113
    invoke-virtual {v11, v13}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v9

    mul-int/lit16 v9, v9, 0x100

    invoke-virtual {v11, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v19

    add-int v9, v9, v19

    .line 114
    iget-object v10, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->chests:Ljava/util/HashMap;

    move-object/from16 v20, v6

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v10, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/ArrayList;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 115
    if-nez v6, :cond_4

    :try_start_5
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    iget-object v10, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->chests:Ljava/util/HashMap;

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v10, v9, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    .line 116
    :cond_4
    :try_start_6
    const-string v9, "hidden"

    const/4 v10, 0x0

    invoke-virtual {v11, v9, v10}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v9

    .line 117
    nop

    .line 118
    if-eqz v9, :cond_7

    .line 119
    const-string v9, "tileset"

    const/4 v10, -0x1

    invoke-virtual {v11, v9, v10}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9

    .line 120
    iget-object v10, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->chestIcons:Ljava/util/HashMap;

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v10, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    .line 121
    if-nez v1, :cond_5

    .line 122
    iget-object v10, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->assets:Ljava/util/HashMap;

    move-object/from16 v21, v1

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    move-object/from16 v22, v0

    const-string v0, "maps/tilesets/%02x.png"

    .line 123
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v23

    move-object/from16 v24, v4

    filled-new-array/range {v23 .. v23}, [Ljava/lang/Object;

    move-result-object v4

    .line 122
    invoke-static {v1, v0, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->bitmap([B)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 124
    if-eqz v0, :cond_6

    const/16 v1, 0xf0

    const/16 v4, 0x10

    invoke-static {v0, v4, v1, v4, v4}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 125
    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->chestIcons:Ljava/util/HashMap;

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v4, v9, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    move-object/from16 v30, v1

    goto :goto_4

    .line 121
    :cond_5
    move-object/from16 v22, v0

    move-object/from16 v21, v1

    move-object/from16 v24, v4

    .line 128
    :cond_6
    move-object/from16 v30, v21

    goto :goto_4

    .line 118
    :cond_7
    move-object/from16 v22, v0

    move-object/from16 v24, v4

    const/4 v1, 0x0

    move-object/from16 v30, v1

    .line 128
    :goto_4
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Chest;

    invoke-virtual {v11, v15}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v26

    invoke-virtual {v11, v14}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v27

    .line 129
    invoke-virtual {v11, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v28

    invoke-virtual {v11, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v11, v8, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v29

    move-object/from16 v25, v0

    invoke-direct/range {v25 .. v30}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Chest;-><init>(IILjava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    .line 128
    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 111
    add-int/lit8 v5, v5, 0x1

    const/4 v9, -0x1

    const/4 v10, 0x0

    move-object/from16 v1, p0

    move-object/from16 v6, v20

    move-object/from16 v0, v22

    move-object/from16 v4, v24

    goto/16 :goto_3

    :cond_8
    move-object/from16 v22, v0

    move-object/from16 v24, v4

    .line 132
    const-string v0, "placedActors"

    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    .line 133
    const-string v1, "maps/actors/enemy_%02x.png"

    const-string v3, "id"

    if-eqz v0, :cond_1b

    const/4 v10, 0x0

    :goto_5
    :try_start_7
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v10, v9, :cond_1b

    .line 134
    invoke-virtual {v0, v10}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    .line 135
    invoke-virtual {v9, v13}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v11

    mul-int/lit16 v11, v11, 0x100

    invoke-virtual {v9, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v18

    add-int v11, v11, v18

    .line 136
    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->placements:Ljava/util/HashMap;

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/ArrayList;

    .line 137
    if-nez v4, :cond_9

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->placements:Ljava/util/HashMap;

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 138
    :cond_9
    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Placement;

    invoke-virtual {v9, v15}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v26

    invoke-virtual {v9, v14}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v27

    .line 139
    move-object/from16 v6, v24

    invoke-virtual {v9, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v28

    invoke-virtual {v9, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v29

    move-object/from16 v23, v0

    move-object/from16 v0, v22

    invoke-virtual {v9, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v30

    move-object/from16 v25, v5

    invoke-direct/range {v25 .. v30}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Placement;-><init>(IIIII)V

    .line 138
    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 140
    invoke-virtual {v9, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_10

    invoke-virtual {v9, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->visiblePlacement(I)Z

    move-result v4

    if-eqz v4, :cond_10

    .line 141
    invoke-virtual {v9, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v9, v13}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    move-object/from16 v24, v8

    invoke-virtual {v9, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v8

    .line 142
    invoke-virtual {v9, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v25

    shl-int/lit8 v26, v4, 0x8

    or-int v26, v26, v25

    .line 143
    move-object/from16 v27, v0

    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->actorIcons:Ljava/util/HashMap;

    move-object/from16 v28, v7

    invoke-static/range {v26 .. v26}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    .line 144
    if-nez v0, :cond_b

    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->assets:Ljava/util/HashMap;

    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    move/from16 v29, v10

    const-string v10, "maps/actors/interaction_%02x_%02x.png"

    .line 145
    move/from16 v30, v11

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    move-object/from16 v31, v1

    invoke-static/range {v25 .. v25}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v11, v1}, [Ljava/lang/Object;

    move-result-object v1

    .line 144
    invoke-static {v7, v10, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->bitmap([B)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 146
    if-nez v0, :cond_a

    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->assets:Ljava/util/HashMap;

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v7, "maps/actors/interaction_%02x.png"

    .line 147
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    .line 146
    invoke-static {v1, v7, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->bitmap([B)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 148
    :cond_a
    if-eqz v0, :cond_c

    iget-object v1, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->actorIcons:Ljava/util/HashMap;

    invoke-static/range {v26 .. v26}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v1, v4, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_6

    .line 144
    :cond_b
    move-object/from16 v31, v1

    move/from16 v29, v10

    move/from16 v30, v11

    .line 149
    :cond_c
    :goto_6
    if-eqz v0, :cond_f

    iget-object v1, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->npcPreviews:[Ljava/util/ArrayList;

    aget-object v1, v1, v5

    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$EnemyPreview;

    .line 150
    const/4 v7, 0x2

    if-ge v5, v7, :cond_d

    and-int/lit8 v7, v8, 0xf

    mul-int/lit16 v10, v7, 0xa0

    goto :goto_7

    :cond_d
    const/4 v10, 0x0

    :goto_7
    invoke-virtual {v9, v15}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v7

    add-int/2addr v10, v7

    .line 151
    const/4 v7, 0x2

    if-ge v5, v7, :cond_e

    shr-int/lit8 v5, v8, 0x4

    const/16 v7, 0x80

    mul-int/2addr v5, v7

    goto :goto_8

    :cond_e
    const/4 v5, 0x0

    :goto_8
    invoke-virtual {v9, v14}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v7

    add-int/2addr v5, v7

    invoke-direct {v4, v8, v10, v5, v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$EnemyPreview;-><init>(IIILandroid/graphics/Bitmap;)V

    .line 149
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 152
    :cond_f
    move-object/from16 v10, v31

    goto/16 :goto_c

    .line 140
    :cond_10
    move-object/from16 v27, v0

    move-object/from16 v31, v1

    move-object/from16 v28, v7

    move-object/from16 v24, v8

    move/from16 v29, v10

    move/from16 v30, v11

    .line 152
    invoke-virtual {v9, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_15

    .line 153
    invoke-virtual {v9, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v9, v13}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v9, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    .line 154
    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->enemyIcons:Ljava/util/HashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/graphics/Bitmap;

    .line 155
    if-nez v5, :cond_11

    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->assets:Ljava/util/HashMap;

    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 156
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    .line 155
    move-object/from16 v10, v31

    invoke-static {v7, v10, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->bitmap([B)Landroid/graphics/Bitmap;

    move-result-object v5

    .line 157
    if-eqz v5, :cond_12

    iget-object v7, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->enemyIcons:Ljava/util/HashMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v7, v0, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_9

    .line 155
    :cond_11
    move-object/from16 v10, v31

    .line 158
    :cond_12
    :goto_9
    if-eqz v5, :cond_16

    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->enemyPreviews:[Ljava/util/ArrayList;

    aget-object v0, v0, v1

    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$EnemyPreview;

    .line 159
    const/4 v8, 0x2

    if-ge v1, v8, :cond_13

    and-int/lit8 v8, v4, 0xf

    mul-int/lit16 v8, v8, 0xa0

    goto :goto_a

    :cond_13
    const/4 v8, 0x0

    :goto_a
    invoke-virtual {v9, v15}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v11

    add-int/2addr v8, v11

    .line 160
    const/4 v11, 0x2

    if-ge v1, v11, :cond_14

    shr-int/lit8 v1, v4, 0x4

    const/16 v11, 0x80

    mul-int/2addr v1, v11

    goto :goto_b

    :cond_14
    const/4 v1, 0x0

    :goto_b
    invoke-virtual {v9, v14}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v11

    add-int/2addr v1, v11

    invoke-direct {v7, v4, v8, v1, v5}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$EnemyPreview;-><init>(IIILandroid/graphics/Bitmap;)V

    .line 158
    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_c

    .line 152
    :cond_15
    move-object/from16 v10, v31

    .line 162
    :cond_16
    :goto_c
    invoke-virtual {v9, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1a

    invoke-virtual {v9, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    const/16 v4, 0xe1

    if-ne v0, v4, :cond_1a

    .line 163
    invoke-virtual {v9, v13}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    const/4 v4, 0x2

    if-ge v0, v4, :cond_1a

    .line 164
    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->rooms:Ljava/util/HashMap;

    invoke-static/range {v30 .. v30}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/json/JSONObject;

    .line 165
    if-nez v0, :cond_17

    const-string v0, ""

    goto :goto_d

    :cond_17
    const-string v4, "layout"

    const-string v5, ""

    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 166
    :goto_d
    invoke-virtual {v9, v14}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    const/16 v5, 0x10

    div-int/2addr v4, v5

    const/16 v7, 0xa

    mul-int/2addr v4, v7

    invoke-virtual {v9, v15}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v8

    div-int/2addr v8, v5

    add-int/2addr v4, v8

    .line 167
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v8, 0x2

    mul-int/2addr v4, v8

    add-int/lit8 v8, v4, 0x2

    if-lt v5, v8, :cond_18

    .line 168
    invoke-virtual {v0, v4, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const/16 v4, 0x10

    invoke-static {v0, v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v0

    const/16 v5, 0xd7

    if-ne v0, v5, :cond_19

    goto :goto_e

    .line 167
    :cond_18
    const/16 v4, 0x10

    .line 168
    :cond_19
    const/4 v1, 0x0

    .line 169
    :goto_e
    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->portals:[Ljava/util/ArrayList;

    invoke-virtual {v9, v13}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    aget-object v0, v0, v5

    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Portal;

    invoke-virtual {v9, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v8

    .line 170
    invoke-virtual {v9, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v11

    and-int/lit8 v11, v11, 0xf

    mul-int/lit16 v11, v11, 0xa0

    invoke-virtual {v9, v15}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v16

    add-int v11, v11, v16

    .line 171
    invoke-virtual {v9, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v16

    const/16 v17, 0x4

    shr-int/lit8 v4, v16, 0x4

    const/16 v7, 0x80

    mul-int/2addr v4, v7

    invoke-virtual {v9, v14}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v7

    add-int/2addr v4, v7

    invoke-direct {v5, v8, v11, v4, v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Portal;-><init>(IIIZ)V

    .line 169
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 133
    :cond_1a
    add-int/lit8 v0, v29, 0x1

    move-object v1, v10

    move-object/from16 v8, v24

    move-object/from16 v22, v27

    move-object/from16 v7, v28

    move v10, v0

    move-object/from16 v24, v6

    move-object/from16 v0, v23

    goto/16 :goto_5

    :cond_1b
    move-object v10, v1

    move-object/from16 v28, v7

    move-object/from16 v24, v8

    .line 174
    const-string v0, "heartPlacements"

    move-object/from16 v1, v28

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 175
    if-eqz v0, :cond_1e

    const/4 v4, 0x0

    :goto_f
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_1e

    .line 176
    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    .line 177
    invoke-virtual {v5, v13}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v5, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v7

    .line 178
    iget-object v8, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->hearts:[Ljava/util/ArrayList;

    aget-object v8, v8, v6

    new-instance v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Heart;

    .line 179
    const/4 v11, 0x2

    if-ge v6, v11, :cond_1c

    and-int/lit8 v11, v7, 0xf

    mul-int/lit16 v11, v11, 0xa0

    goto :goto_10

    :cond_1c
    const/4 v11, 0x0

    :goto_10
    invoke-virtual {v5, v15}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v16

    add-int v11, v11, v16

    .line 180
    move-object/from16 v16, v0

    const/4 v0, 0x2

    if-ge v6, v0, :cond_1d

    shr-int/lit8 v0, v7, 0x4

    const/16 v6, 0x80

    mul-int/2addr v0, v6

    goto :goto_11

    :cond_1d
    const/4 v0, 0x0

    :goto_11
    invoke-virtual {v5, v14}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    add-int/2addr v0, v5

    invoke-direct {v9, v7, v11, v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Heart;-><init>(III)V

    .line 178
    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 175
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v0, v16

    goto :goto_f

    .line 182
    :cond_1e
    const-string v0, "dungeonFloors"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 183
    if-eqz v0, :cond_1f

    const/4 v4, 0x0

    :goto_12
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_1f

    .line 184
    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    .line 185
    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->dungeonFloors:Ljava/util/ArrayList;

    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonFloor;

    invoke-direct {v7, v5}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$DungeonFloor;-><init>(Lorg/json/JSONObject;)V

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 183
    add-int/lit8 v4, v4, 0x1

    goto :goto_12

    .line 187
    :cond_1f
    const-string v0, "seedTrees"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0

    .line 188
    const-string v4, ".png"

    if-eqz v0, :cond_23

    const/4 v5, 0x0

    :goto_13
    :try_start_8
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v5, v6, :cond_23

    .line 189
    invoke-virtual {v0, v5}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    .line 190
    invoke-virtual {v6, v13}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v7

    const-string v8, "type"

    invoke-virtual {v6, v8}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v8

    .line 191
    iget-object v9, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->seedIcons:Ljava/util/HashMap;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/graphics/Bitmap;

    .line 192
    if-nez v9, :cond_20

    iget-object v9, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->assets:Ljava/util/HashMap;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v16, v0

    const-string v0, "maps/seeds/"

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->bitmap([B)Landroid/graphics/Bitmap;

    move-result-object v9

    .line 193
    if-eqz v9, :cond_21

    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->seedIcons:Ljava/util/HashMap;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-virtual {v0, v8, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_14

    .line 192
    :cond_20
    move-object/from16 v16, v0

    .line 194
    :cond_21
    :goto_14
    if-eqz v9, :cond_22

    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->seedTrees:[Ljava/util/ArrayList;

    aget-object v0, v0, v7

    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$SeedTree;

    invoke-virtual {v6, v15}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v8

    .line 195
    invoke-virtual {v6, v14}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v11

    move-object/from16 v17, v14

    move-object/from16 v14, v24

    invoke-virtual {v6, v14}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v7, v8, v11, v6, v9}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$SeedTree;-><init>(IILjava/lang/String;Landroid/graphics/Bitmap;)V

    .line 194
    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_15

    :cond_22
    move-object/from16 v17, v14

    move-object/from16 v14, v24

    .line 188
    :goto_15
    add-int/lit8 v5, v5, 0x1

    move-object/from16 v24, v14

    move-object/from16 v0, v16

    move-object/from16 v14, v17

    goto/16 :goto_13

    .line 197
    :cond_23
    const-string v0, "enemyPreviews"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 198
    if-eqz v0, :cond_28

    const/4 v5, 0x0

    :goto_16
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v5, v6, :cond_28

    .line 199
    invoke-virtual {v0, v5}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    .line 200
    invoke-virtual {v6, v13}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v6, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v8

    .line 201
    invoke-virtual {v6, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    .line 202
    iget-object v9, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->enemyIcons:Ljava/util/HashMap;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/graphics/Bitmap;

    .line 203
    if-nez v9, :cond_24

    iget-object v9, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->assets:Ljava/util/HashMap;

    sget-object v11, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 204
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    filled-new-array {v14}, [Ljava/lang/Object;

    move-result-object v14

    .line 203
    invoke-static {v11, v10, v14}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [B

    invoke-static {v9}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->bitmap([B)Landroid/graphics/Bitmap;

    move-result-object v9

    .line 205
    if-eqz v9, :cond_24

    iget-object v11, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->enemyIcons:Ljava/util/HashMap;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v11, v6, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 206
    :cond_24
    if-eqz v9, :cond_27

    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->randomEnemyPreviews:[Ljava/util/ArrayList;

    aget-object v6, v6, v7

    new-instance v11, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$EnemyPreview;

    .line 207
    const/4 v14, 0x2

    if-ge v7, v14, :cond_25

    and-int/lit8 v15, v8, 0xf

    mul-int/lit16 v15, v15, 0xa0

    add-int/lit8 v15, v15, 0x50

    goto :goto_17

    :cond_25
    const/16 v15, 0x80

    .line 208
    :goto_17
    if-ge v7, v14, :cond_26

    shr-int/lit8 v7, v8, 0x4

    const/16 v14, 0x80

    mul-int/2addr v7, v14

    add-int/lit8 v7, v7, 0x40

    goto :goto_18

    :cond_26
    const/16 v14, 0x80

    const/16 v7, 0x58

    :goto_18
    invoke-direct {v11, v8, v15, v7, v9}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$EnemyPreview;-><init>(IIILandroid/graphics/Bitmap;)V

    .line 206
    invoke-virtual {v6, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_19

    :cond_27
    const/16 v14, 0x80

    .line 198
    :goto_19
    add-int/lit8 v5, v5, 0x1

    goto :goto_16

    .line 210
    :cond_28
    const-string v0, "objectNames"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    iput-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->names:Lorg/json/JSONObject;

    .line 211
    const-string v0, "treasureNames"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    iput-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->treasureNames:Lorg/json/JSONObject;

    .line 212
    const-string v0, "bossHealth"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    iput-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->bossHealth:Lorg/json/JSONObject;

    .line 213
    const-string v0, "linkOamAnchors"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    iput-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->linkOamAnchors:Lorg/json/JSONArray;

    .line 214
    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->assets:Ljava/util/HashMap;

    const-string v3, "maps/sword_tiles.png"

    invoke-virtual {v0, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->bitmap([B)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->swordTiles:Landroid/graphics/Bitmap;

    .line 215
    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->assets:Ljava/util/HashMap;

    const-string v3, "maps/portal.png"

    invoke-virtual {v0, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->bitmap([B)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->portalIcon:Landroid/graphics/Bitmap;

    .line 216
    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->assets:Ljava/util/HashMap;

    const-string v3, "maps/room_palette_indices/038.png"

    invoke-virtual {v0, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->bitmap([B)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->treePaletteIndices:Landroid/graphics/Bitmap;

    .line 217
    const-string v0, "itemIcons"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 218
    if-eqz v0, :cond_2a

    const/4 v10, 0x0

    :goto_1a
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v10, v1, :cond_2a

    .line 219
    invoke-virtual {v0, v10}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 220
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "maps/items/"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->iconKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 221
    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->assets:Ljava/util/HashMap;

    invoke-virtual {v5, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->bitmap([B)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 222
    if-eqz v3, :cond_29

    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->itemIcons:Ljava/util/HashMap;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->iconKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 218
    :cond_29
    add-int/lit8 v10, v10, 0x1

    goto :goto_1a

    .line 224
    :cond_2a
    const/4 v10, 0x0

    :goto_1b
    const/4 v0, 0x4

    if-ge v10, v0, :cond_2c

    const/4 v1, 0x0

    :goto_1c
    const/4 v3, 0x2

    if-ge v1, v3, :cond_2b

    .line 225
    const-string v5, "up"

    const-string v6, "right"

    const-string v7, "down"

    const-string v8, "left"

    filled-new-array {v5, v6, v7, v8}, [Ljava/lang/String;

    move-result-object v5

    aget-object v5, v5, v10

    .line 226
    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->link:[[Landroid/graphics/Bitmap;

    aget-object v6, v6, v10

    iget-object v7, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->assets:Ljava/util/HashMap;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "maps/link_"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v8, "_"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->bitmap([B)Landroid/graphics/Bitmap;

    move-result-object v5

    aput-object v5, v6, v1

    .line 224
    add-int/lit8 v1, v1, 0x1

    goto :goto_1c

    :cond_2b
    add-int/lit8 v10, v10, 0x1

    goto :goto_1b

    .line 228
    :cond_2c
    const-string v0, "com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    .line 229
    const/4 v1, 0x0

    new-array v3, v1, [Ljava/lang/Class;

    invoke-virtual {v0, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v3

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v3, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->client:Ljava/lang/Object;

    .line 230
    const-string v1, "readBatch"

    const-class v3, Ljava/util/List;

    sget-object v4, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    filled-new-array {v3, v4}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->read:Ljava/lang/reflect/Method;

    .line 231
    const-string v0, "kotlin.Pair"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/Object;

    const-class v3, Ljava/lang/Object;

    filled-new-array {v1, v3}, [Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    iput-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->pair:Ljava/lang/reflect/Constructor;

    .line 232
    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$$ExternalSyntheticLambda5;
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    move-object/from16 v1, p0

    :try_start_9
    invoke-direct {v4, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$$ExternalSyntheticLambda5;-><init>(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;)V

    sget-object v9, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v5, 0x0

    const-wide/16 v7, 0xc

    invoke-interface/range {v3 .. v9}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    .line 233
    goto :goto_1f

    :catch_0
    move-exception v0

    move-object/from16 v1, p0

    goto :goto_1e

    .line 103
    :cond_2d
    new-instance v0, Ljava/io/IOException;

    const-string v3, "Missing Oracle catalog"

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_1

    .line 93
    :catchall_0
    move-exception v0

    move-object v3, v0

    :try_start_a
    invoke-virtual {v6}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    goto :goto_1d

    :catchall_1
    move-exception v0

    move-object v4, v0

    :try_start_b
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1d
    throw v3
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_1

    .line 233
    :catch_1
    move-exception v0

    :goto_1e
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$$ExternalSyntheticLambda6;

    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$$ExternalSyntheticLambda6;-><init>(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;)V

    invoke-virtual {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->post(Ljava/lang/Runnable;)Z

    .line 234
    :goto_1f
    return-void
.end method

.method synthetic lambda$poll$3$com-chimeragaming-pixelnavigator-games-zeldaoracleages-OracleAgesTrackingView(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;)V
    .locals 1

    .line 327
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;

    if-ne v0, p1, :cond_0

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->detected:Z

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    const-string p1, "Start Oracle of Ages"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->invalidate()V

    :cond_0
    return-void
.end method

.method synthetic lambda$poll$4$com-chimeragaming-pixelnavigator-games-zeldaoracleages-OracleAgesTrackingView(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;)V
    .locals 1

    .line 380
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;

    if-ne v0, p1, :cond_0

    const-string p1, "Room map unavailable"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->invalidate()V

    :cond_0
    return-void
.end method

.method synthetic lambda$poll$6$com-chimeragaming-pixelnavigator-games-zeldaoracleages-OracleAgesTrackingView(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;)V
    .locals 3

    .line 646
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->queued:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 647
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;

    if-ne v1, p1, :cond_0

    if-eqz v0, :cond_0

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->apply(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;)V

    .line 648
    :cond_0
    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 3

    .line 89
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;

    .line 90
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$$ExternalSyntheticLambda7;

    invoke-direct {v2, p0, v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$$ExternalSyntheticLambda7;-><init>(Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ScheduledExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 235
    return-void
.end method

.method public onCompanionSettingsChanged()V
    .locals 0

    .line 1340
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->invalidate()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 1337
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->close()V

    :cond_0
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 25

    .line 1070
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 1071
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    const/high16 v9, 0x40000000    # 2.0f

    if-nez v0, :cond_2

    iget-boolean v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->mapOnly:Z

    if-nez v0, :cond_0

    iget-boolean v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->embedded:Z

    if-nez v0, :cond_1

    :cond_0
    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->message:Ljava/lang/String;

    const/high16 v0, 0x41a00000    # 20.0f

    invoke-direct {v7, v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->dp(F)F

    move-result v3

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    div-float v4, v0, v9

    const v5, -0x333334

    const/high16 v6, 0x41800000    # 16.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->label(Landroid/graphics/Canvas;Ljava/lang/String;FFIF)V

    :cond_1
    return-void

    .line 1072
    :cond_2
    iget-boolean v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->cameraAnimating:Z

    const/4 v1, 0x0

    const/high16 v10, 0x3f800000    # 1.0f

    if-eqz v0, :cond_4

    .line 1073
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 1074
    iget-wide v4, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->cameraFrameTime:J

    sub-long v4, v2, v4

    const-wide/16 v11, 0x40

    invoke-static {v11, v12, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    const-wide/16 v11, 0x1

    invoke-static {v11, v12, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    long-to-float v0, v4

    .line 1075
    neg-float v0, v0

    const/high16 v4, 0x428c0000    # 70.0f

    div-float/2addr v0, v4

    float-to-double v4, v0

    invoke-static {v4, v5}, Ljava/lang/Math;->exp(D)D

    move-result-wide v4

    double-to-float v0, v4

    sub-float v0, v10, v0

    .line 1076
    iget v4, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panX:F

    iget v5, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->targetPanX:F

    iget v6, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panX:F

    sub-float/2addr v5, v6

    mul-float/2addr v5, v0

    add-float/2addr v4, v5

    iput v4, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panX:F

    iget v4, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panY:F

    iget v5, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->targetPanY:F

    iget v6, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panY:F

    sub-float/2addr v5, v6

    mul-float/2addr v5, v0

    add-float/2addr v4, v5

    iput v4, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panY:F

    .line 1077
    iput-wide v2, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->cameraFrameTime:J

    .line 1078
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->targetPanX:F

    iget v2, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panX:F

    sub-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v2, 0x3f000000    # 0.5f

    cmpg-float v0, v0, v2

    if-gez v0, :cond_3

    iget v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->targetPanY:F

    iget v3, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panY:F

    sub-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpg-float v0, v0, v2

    if-gez v0, :cond_3

    .line 1079
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->targetPanX:F

    iput v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panX:F

    iget v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->targetPanY:F

    iput v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panY:F

    iput-boolean v1, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->cameraAnimating:Z

    goto :goto_0

    .line 1080
    :cond_3
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->postInvalidateOnAnimation()V

    .line 1082
    :cond_4
    :goto_0
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->scale()F

    move-result v11

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->map:Landroid/graphics/Bitmap;

    .line 1083
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v13, -0x1

    invoke-virtual {v0, v13}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v14, 0xff

    invoke-virtual {v0, v14}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 1084
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->mapTop()F

    move-result v0

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    const/4 v15, 0x0

    invoke-virtual {v8, v15, v0, v2, v3}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 1085
    new-instance v0, Landroid/graphics/RectF;

    iget v2, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panX:F

    iget v3, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panY:F

    iget v4, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panX:F

    invoke-virtual {v12}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v5, v11

    add-float/2addr v4, v5

    iget v5, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panY:F

    invoke-virtual {v12}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v6, v11

    add-float/2addr v5, v6

    invoke-direct {v0, v2, v3, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v6, 0x0

    invoke-virtual {v8, v12, v6, v0, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1086
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->treeOverlay:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_5

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->atlas()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 1087
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panX:F

    const/high16 v2, 0x44a00000    # 1280.0f

    mul-float/2addr v2, v11

    add-float/2addr v0, v2

    iget v2, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panY:F

    const/high16 v3, 0x43c00000    # 384.0f

    mul-float/2addr v3, v11

    add-float/2addr v2, v3

    .line 1088
    iget-object v3, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->treeOverlay:Landroid/graphics/Bitmap;

    new-instance v4, Landroid/graphics/RectF;

    const/high16 v5, 0x43200000    # 160.0f

    mul-float/2addr v5, v11

    add-float/2addr v5, v0

    const/high16 v16, 0x43000000    # 128.0f

    mul-float v16, v16, v11

    add-float v10, v2, v16

    invoke-direct {v4, v0, v2, v5, v10}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v8, v3, v6, v4, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1090
    :cond_5
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v13}, Landroid/graphics/Paint;->setColor(I)V

    .line 1091
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->tileChanges:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/high16 v3, 0x41800000    # 16.0f

    if-eqz v2, :cond_a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$TileChange;

    .line 1092
    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$TileChange;->sheet:Landroid/graphics/Bitmap;

    if-eqz v4, :cond_6

    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$TileChange;->sheet:Landroid/graphics/Bitmap;

    goto :goto_2

    :cond_6
    iget-object v4, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->metatiles:Landroid/graphics/Bitmap;

    .line 1093
    :goto_2
    if-nez v4, :cond_7

    goto :goto_1

    .line 1094
    :cond_7
    iget v5, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panX:F

    iget v10, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$TileChange;->x:I

    int-to-float v10, v10

    mul-float/2addr v10, v11

    add-float/2addr v5, v10

    iget v10, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panY:F

    iget v1, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$TileChange;->y:I

    int-to-float v1, v1

    mul-float/2addr v1, v11

    add-float/2addr v10, v1

    .line 1095
    mul-float/2addr v3, v11

    add-float v1, v5, v3

    cmpg-float v18, v1, v15

    if-ltz v18, :cond_9

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->getWidth()I

    move-result v14

    int-to-float v14, v14

    cmpl-float v14, v5, v14

    if-gtz v14, :cond_9

    add-float/2addr v3, v10

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->mapTop()F

    move-result v14

    cmpg-float v14, v3, v14

    if-ltz v14, :cond_9

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->getHeight()I

    move-result v14

    int-to-float v14, v14

    cmpl-float v14, v10, v14

    if-lez v14, :cond_8

    const/4 v1, 0x0

    goto :goto_3

    .line 1096
    :cond_8
    iget v14, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$TileChange;->tile:I

    and-int/lit8 v14, v14, 0xf

    mul-int/lit8 v14, v14, 0x10

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$TileChange;->tile:I

    shr-int/lit8 v2, v2, 0x4

    mul-int/lit8 v2, v2, 0x10

    .line 1097
    new-instance v6, Landroid/graphics/Rect;

    add-int/lit8 v9, v14, 0x10

    add-int/lit8 v13, v2, 0x10

    invoke-direct {v6, v14, v2, v9, v13}, Landroid/graphics/Rect;-><init>(IIII)V

    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2, v5, v10, v1, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v8, v4, v6, v2, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1100
    const/4 v1, 0x0

    const/4 v6, 0x0

    const/high16 v9, 0x40000000    # 2.0f

    const/4 v13, -0x1

    const/16 v14, 0xff

    goto :goto_1

    .line 1095
    :cond_9
    const/4 v1, 0x0

    const/4 v6, 0x0

    const/high16 v9, 0x40000000    # 2.0f

    const/4 v13, -0x1

    :goto_3
    const/16 v14, 0xff

    goto :goto_1

    .line 1101
    :cond_a
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->previews:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_b
    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$EnemyPreview;

    .line 1102
    iget v2, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panX:F

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$EnemyPreview;->x:I

    int-to-float v4, v4

    mul-float/2addr v4, v11

    add-float/2addr v2, v4

    iget v4, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panY:F

    iget v5, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$EnemyPreview;->y:I

    int-to-float v5, v5

    mul-float/2addr v5, v11

    add-float/2addr v4, v5

    .line 1103
    cmpg-float v5, v2, v15

    if-ltz v5, :cond_b

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->getWidth()I

    move-result v5

    int-to-float v5, v5

    cmpl-float v5, v2, v5

    if-gtz v5, :cond_b

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->mapTop()F

    move-result v5

    cmpg-float v5, v4, v5

    if-ltz v5, :cond_b

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->getHeight()I

    move-result v5

    int-to-float v5, v5

    cmpl-float v5, v4, v5

    if-lez v5, :cond_c

    goto :goto_4

    .line 1104
    :cond_c
    mul-float v5, v11, v3

    .line 1105
    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$EnemyPreview;->icon:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    int-to-float v6, v6

    div-float v6, v5, v6

    iget-object v9, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$EnemyPreview;->icon:Landroid/graphics/Bitmap;

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    int-to-float v9, v9

    div-float/2addr v5, v9

    invoke-static {v6, v5}, Ljava/lang/Math;->min(FF)F

    move-result v5

    .line 1106
    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$EnemyPreview;->icon:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v6, v5

    iget-object v9, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$EnemyPreview;->icon:Landroid/graphics/Bitmap;

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    int-to-float v9, v9

    mul-float/2addr v9, v5

    .line 1107
    iget-object v5, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v10, -0x1

    invoke-virtual {v5, v10}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v5, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v10, 0xa5

    invoke-virtual {v5, v10}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1108
    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$EnemyPreview;->icon:Landroid/graphics/Bitmap;

    new-instance v5, Landroid/graphics/RectF;

    const/high16 v10, 0x40000000    # 2.0f

    div-float/2addr v6, v10

    sub-float v13, v2, v6

    div-float/2addr v9, v10

    sub-float v10, v4, v9

    add-float/2addr v2, v6

    add-float/2addr v4, v9

    invoke-direct {v5, v13, v10, v2, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v8, v1, v4, v5, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1110
    goto/16 :goto_4

    .line 1111
    :cond_d
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v1, 0xff

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1112
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->offscreen:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_e
    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_13

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ProjectedActor;

    .line 1113
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ProjectedActor;->frames:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_f

    .line 1114
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ProjectedActor;->icon:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_e

    .line 1115
    iget v2, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panX:F

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ProjectedActor;->x:I

    int-to-float v4, v4

    mul-float/2addr v4, v11

    add-float/2addr v2, v4

    iget v4, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panY:F

    iget v5, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ProjectedActor;->y:I

    int-to-float v5, v5

    mul-float/2addr v5, v11

    add-float/2addr v4, v5

    .line 1116
    mul-float v5, v11, v3

    .line 1117
    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ProjectedActor;->icon:Landroid/graphics/Bitmap;

    new-instance v6, Landroid/graphics/RectF;

    const/high16 v9, 0x40000000    # 2.0f

    div-float/2addr v5, v9

    sub-float v9, v2, v5

    sub-float v10, v4, v5

    add-float/2addr v2, v5

    add-float/2addr v4, v5

    invoke-direct {v6, v9, v10, v2, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v8, v1, v4, v6, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1119
    goto :goto_5

    .line 1122
    :cond_f
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ProjectedActor;->frames:Ljava/util/ArrayList;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    const-wide/16 v9, 0xb4

    div-long/2addr v4, v9

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ProjectedActor;->frames:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    int-to-long v9, v6

    rem-long/2addr v4, v9

    long-to-int v4, v4

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    .line 1123
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_10
    :goto_6
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_12

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;

    .line 1124
    iget v5, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panX:F

    iget v6, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ProjectedActor;->x:I

    iget v9, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;->x:I

    add-int/2addr v6, v9

    int-to-float v6, v6

    mul-float/2addr v6, v11

    add-float/2addr v5, v6

    .line 1125
    iget v6, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panY:F

    iget v9, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$ProjectedActor;->y:I

    iget v10, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;->y:I

    add-int/2addr v9, v10

    int-to-float v9, v9

    mul-float/2addr v9, v11

    add-float/2addr v6, v9

    .line 1126
    iget-object v9, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    int-to-float v9, v9

    mul-float/2addr v9, v11

    .line 1127
    iget-object v10, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    int-to-float v10, v10

    mul-float/2addr v10, v11

    .line 1128
    add-float/2addr v9, v5

    cmpg-float v13, v9, v15

    if-ltz v13, :cond_10

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->getWidth()I

    move-result v13

    int-to-float v13, v13

    cmpl-float v13, v5, v13

    if-gtz v13, :cond_10

    add-float/2addr v10, v6

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->mapTop()F

    move-result v13

    cmpg-float v13, v10, v13

    if-ltz v13, :cond_10

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->getHeight()I

    move-result v13

    int-to-float v13, v13

    cmpl-float v13, v6, v13

    if-lez v13, :cond_11

    goto :goto_6

    .line 1129
    :cond_11
    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;->image:Landroid/graphics/Bitmap;

    new-instance v13, Landroid/graphics/RectF;

    invoke-direct {v13, v5, v6, v9, v10}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v5, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v6, 0x0

    invoke-virtual {v8, v4, v6, v13, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1130
    goto :goto_6

    .line 1131
    :cond_12
    goto/16 :goto_5

    .line 1132
    :cond_13
    iget-object v9, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;

    .line 1133
    const/high16 v0, 0x41000000    # 8.0f

    if-eqz v9, :cond_18

    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->atlas()Z

    move-result v1

    if-eqz v1, :cond_18

    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->flags:[B

    if-eqz v1, :cond_18

    iget-object v1, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->portalIcon:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_18

    .line 1134
    iget-object v1, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->portals:[Ljava/util/ArrayList;

    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->group:I

    aget-object v1, v1, v2

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_14
    :goto_7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_18

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Portal;

    .line 1135
    iget-object v4, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->flags:[B

    iget v5, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Portal;->room:I

    aget-byte v4, v4, v5

    const/16 v5, 0xff

    and-int/2addr v4, v5

    .line 1136
    and-int/lit8 v4, v4, 0x8

    if-eqz v4, :cond_15

    iget-object v4, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->portalIcon:Landroid/graphics/Bitmap;

    goto :goto_8

    :cond_15
    const/4 v4, 0x0

    .line 1137
    :goto_8
    if-nez v4, :cond_16

    goto :goto_7

    .line 1138
    :cond_16
    iget v5, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panX:F

    iget v6, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Portal;->x:I

    int-to-float v6, v6

    mul-float/2addr v6, v11

    add-float/2addr v5, v6

    iget v6, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panY:F

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Portal;->y:I

    int-to-float v2, v2

    mul-float/2addr v2, v11

    add-float/2addr v6, v2

    .line 1139
    mul-float v2, v11, v0

    add-float v10, v5, v2

    cmpg-float v13, v10, v15

    if-ltz v13, :cond_14

    sub-float/2addr v5, v2

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->getWidth()I

    move-result v13

    int-to-float v13, v13

    cmpl-float v13, v5, v13

    if-gtz v13, :cond_14

    add-float v13, v6, v2

    .line 1140
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->mapTop()F

    move-result v14

    cmpg-float v14, v13, v14

    if-ltz v14, :cond_14

    sub-float/2addr v6, v2

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    cmpl-float v2, v6, v2

    if-lez v2, :cond_17

    goto :goto_7

    .line 1141
    :cond_17
    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v14, -0x1

    invoke-virtual {v2, v14}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v14, 0xff

    invoke-virtual {v2, v14}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1142
    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2, v5, v6, v10, v13}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v5, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v6, 0x0

    invoke-virtual {v8, v4, v6, v2, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1144
    goto :goto_7

    .line 1145
    :cond_18
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->worldX:I

    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->x:I

    sub-int v10, v1, v2

    .line 1146
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->worldY:I

    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->y:I

    sub-int v13, v1, v2

    .line 1147
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->swords:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;

    .line 1148
    iget v4, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panX:F

    iget v5, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;->x:I

    add-int/2addr v5, v10

    int-to-float v5, v5

    mul-float/2addr v5, v11

    add-float/2addr v4, v5

    .line 1149
    iget v5, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panY:F

    iget v6, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;->y:I

    add-int/2addr v6, v13

    int-to-float v6, v6

    mul-float/2addr v6, v11

    add-float/2addr v5, v6

    .line 1150
    mul-float v6, v11, v0

    add-float/2addr v6, v4

    cmpg-float v14, v6, v15

    if-ltz v14, :cond_1a

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->getWidth()I

    move-result v14

    int-to-float v14, v14

    cmpl-float v14, v4, v14

    if-gtz v14, :cond_1a

    mul-float v14, v11, v3

    add-float/2addr v14, v5

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->mapTop()F

    move-result v20

    cmpg-float v20, v14, v20

    if-ltz v20, :cond_1a

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    cmpl-float v3, v5, v3

    if-lez v3, :cond_19

    goto :goto_a

    .line 1151
    :cond_19
    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;->image:Landroid/graphics/Bitmap;

    new-instance v3, Landroid/graphics/RectF;

    invoke-direct {v3, v4, v5, v6, v14}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v4, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v8, v2, v5, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1153
    const/high16 v3, 0x41800000    # 16.0f

    goto :goto_9

    .line 1150
    :cond_1a
    :goto_a
    const/high16 v3, 0x41800000    # 16.0f

    goto :goto_9

    .line 1154
    :cond_1b
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->avatar:Landroid/graphics/Bitmap;

    .line 1155
    iget v2, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panX:F

    iget-object v3, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->worldX:I

    int-to-float v3, v3

    mul-float/2addr v3, v11

    add-float/2addr v2, v3

    iget v3, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panY:F

    iget-object v4, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->worldY:I

    int-to-float v4, v4

    mul-float/2addr v4, v11

    add-float/2addr v3, v4

    .line 1156
    if-eqz v1, :cond_1c

    iget-object v4, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v5, -0x1

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    new-instance v4, Landroid/graphics/RectF;

    const/high16 v5, 0x42000000    # 32.0f

    mul-float/2addr v5, v11

    sub-float v6, v2, v5

    sub-float v14, v3, v5

    add-float/2addr v2, v5

    add-float/2addr v3, v5

    invoke-direct {v4, v6, v14, v2, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v8, v1, v3, v4, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_b

    .line 1158
    :cond_1c
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;

    if-eqz v1, :cond_1d

    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->link:[[Landroid/graphics/Bitmap;

    iget-object v4, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->direction:I

    aget-object v1, v1, v4

    const/4 v4, 0x0

    aget-object v1, v1, v4

    if-eqz v1, :cond_1d

    .line 1159
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v5, -0x1

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->link:[[Landroid/graphics/Bitmap;

    iget-object v5, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->direction:I

    aget-object v1, v1, v5

    aget-object v1, v1, v4

    new-instance v4, Landroid/graphics/RectF;

    mul-float v5, v11, v0

    sub-float v6, v2, v5

    sub-float v14, v3, v5

    add-float/2addr v2, v5

    add-float/2addr v3, v5

    invoke-direct {v4, v6, v14, v2, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v8, v1, v3, v4, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_b

    .line 1162
    :cond_1d
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v4, 0xbd

    const/16 v5, 0x67

    const/16 v6, 0x48

    invoke-static {v6, v4, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v1, 0x40c00000    # 6.0f

    invoke-direct {v7, v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->dp(F)F

    move-result v1

    const/high16 v4, 0x40a00000    # 5.0f

    mul-float/2addr v4, v11

    invoke-static {v1, v4}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iget-object v4, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v8, v2, v3, v1, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 1163
    :goto_b
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1164
    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->sprites:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_21

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;

    .line 1165
    iget v3, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panX:F

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;->x:I

    add-int/2addr v4, v10

    int-to-float v4, v4

    mul-float/2addr v4, v11

    add-float/2addr v3, v4

    iget v4, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panY:F

    iget v5, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;->y:I

    add-int/2addr v5, v13

    int-to-float v5, v5

    mul-float/2addr v5, v11

    add-float/2addr v4, v5

    .line 1166
    mul-float v5, v11, v0

    add-float/2addr v5, v3

    cmpg-float v6, v5, v15

    if-ltz v6, :cond_1f

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->getWidth()I

    move-result v6

    int-to-float v6, v6

    cmpl-float v6, v3, v6

    if-gtz v6, :cond_1f

    const/high16 v6, 0x41800000    # 16.0f

    mul-float v14, v11, v6

    add-float/2addr v14, v4

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->mapTop()F

    move-result v16

    cmpg-float v16, v14, v16

    if-ltz v16, :cond_20

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    cmpl-float v0, v4, v0

    if-lez v0, :cond_1e

    goto :goto_d

    .line 1167
    :cond_1e
    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;->image:Landroid/graphics/Bitmap;

    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2, v3, v4, v5, v14}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v3, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v14, 0x0

    invoke-virtual {v8, v0, v14, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1168
    const/high16 v0, 0x41000000    # 8.0f

    goto :goto_c

    .line 1166
    :cond_1f
    const/high16 v6, 0x41800000    # 16.0f

    :cond_20
    const/4 v14, 0x0

    :goto_d
    const/high16 v0, 0x41000000    # 8.0f

    goto :goto_c

    .line 1169
    :cond_21
    const/4 v14, 0x0

    if-eqz v9, :cond_24

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->chests:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :cond_22
    :goto_e
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_24

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Chest;

    .line 1170
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panX:F

    iget v1, v3, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Chest;->x:I

    int-to-float v1, v1

    mul-float/2addr v1, v11

    add-float v4, v0, v1

    iget v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panY:F

    iget v1, v3, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Chest;->y:I

    int-to-float v1, v1

    mul-float/2addr v1, v11

    add-float v5, v0, v1

    .line 1171
    cmpg-float v0, v4, v15

    if-ltz v0, :cond_22

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    cmpl-float v0, v4, v0

    if-gtz v0, :cond_22

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->mapTop()F

    move-result v0

    cmpg-float v0, v5, v0

    if-ltz v0, :cond_22

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    cmpl-float v0, v5, v0

    if-lez v0, :cond_23

    goto :goto_e

    .line 1172
    :cond_23
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v2, v12

    move v6, v11

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->drawChest(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Chest;FFF)V

    .line 1173
    goto :goto_e

    .line 1174
    :cond_24
    if-eqz v9, :cond_27

    .line 1175
    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->itemIcons:Ljava/util/HashMap;

    const-string v1, "heart_piece"

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v12, v0

    check-cast v12, Landroid/graphics/Bitmap;

    .line 1176
    if-eqz v12, :cond_27

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->hearts:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :cond_25
    :goto_f
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_27

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Heart;

    .line 1177
    iget v1, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panX:F

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Heart;->x:I

    int-to-float v2, v2

    mul-float/2addr v2, v11

    add-float v3, v1, v2

    iget v1, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panY:F

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Heart;->y:I

    int-to-float v0, v0

    mul-float/2addr v0, v11

    add-float v4, v1, v0

    .line 1178
    cmpg-float v0, v3, v15

    if-ltz v0, :cond_25

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    cmpl-float v0, v3, v0

    if-gtz v0, :cond_25

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->mapTop()F

    move-result v0

    cmpg-float v0, v4, v0

    if-ltz v0, :cond_25

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    cmpl-float v0, v4, v0

    if-lez v0, :cond_26

    goto :goto_f

    .line 1179
    :cond_26
    const/4 v6, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object v2, v12

    move v5, v11

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->drawItem(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFZ)V

    .line 1180
    goto :goto_f

    .line 1182
    :cond_27
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->actors:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :cond_28
    :goto_10
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/16 v6, 0x60

    const/4 v5, 0x1

    if-eqz v0, :cond_2f

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;

    .line 1183
    iget v0, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->kind:I

    if-nez v0, :cond_28

    if-eqz v9, :cond_28

    iget v0, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->sourceKind:I

    if-ne v0, v5, :cond_29

    iget v0, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->id:I

    if-ne v0, v6, :cond_29

    .line 1184
    goto :goto_10

    .line 1185
    :cond_29
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panX:F

    iget v1, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->x:I

    add-int/2addr v1, v10

    int-to-float v1, v1

    mul-float/2addr v1, v11

    add-float v3, v0, v1

    iget v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panY:F

    iget v1, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->y:I

    add-int/2addr v1, v13

    int-to-float v1, v1

    mul-float/2addr v1, v11

    add-float v5, v0, v1

    .line 1186
    cmpg-float v0, v3, v15

    if-ltz v0, :cond_28

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    cmpl-float v0, v3, v0

    if-gtz v0, :cond_28

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->mapTop()F

    move-result v0

    cmpg-float v0, v5, v0

    if-ltz v0, :cond_28

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    cmpl-float v0, v5, v0

    if-lez v0, :cond_2a

    goto :goto_10

    .line 1187
    :cond_2a
    iget-object v0, v9, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Session;->itemIcons:Ljava/util/HashMap;

    iget-object v1, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->name:Ljava/lang/String;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->itemIconKey(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Landroid/graphics/Bitmap;

    .line 1188
    if-eqz v2, :cond_2b

    const-string v0, "heart piece"

    iget-object v1, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move v4, v5

    move v5, v11

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->drawItem(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFZ)V

    goto :goto_13

    .line 1189
    :cond_2b
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->sprites:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v16

    :goto_11
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2e

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;->x:I

    add-int/lit8 v1, v1, 0x4

    iget v2, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->x:I

    sub-int/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    const/16 v2, 0xc

    if-ge v1, v2, :cond_2d

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;->y:I

    add-int/lit8 v1, v1, 0x8

    iget v2, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->y:I

    sub-int/2addr v1, v2

    .line 1190
    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    const/16 v2, 0xe

    if-ge v1, v2, :cond_2c

    .line 1191
    iget v1, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panX:F

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;->x:I

    add-int/2addr v2, v10

    add-int/lit8 v2, v2, 0x4

    int-to-float v2, v2

    mul-float/2addr v2, v11

    add-float v3, v1, v2

    .line 1192
    iget v1, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panY:F

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;->y:I

    add-int/2addr v2, v13

    add-int/lit8 v2, v2, 0x8

    int-to-float v2, v2

    mul-float/2addr v2, v11

    add-float v5, v1, v2

    .line 1193
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Sprite;->image:Landroid/graphics/Bitmap;

    const/4 v6, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v19, v4

    move v4, v5

    move v5, v11

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->drawItem(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFZ)V

    goto :goto_12

    .line 1190
    :cond_2c
    move-object/from16 v19, v4

    goto :goto_12

    .line 1189
    :cond_2d
    move-object/from16 v19, v4

    :goto_12
    move-object/from16 v4, v19

    goto :goto_11

    .line 1195
    :cond_2e
    :goto_13
    goto/16 :goto_10

    .line 1196
    :cond_2f
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->actors:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_14
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_34

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v12, v0

    check-cast v12, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;

    .line 1197
    iget v0, v12, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->maxHealth:I

    if-lez v0, :cond_33

    iget v0, v12, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->health:I

    if-lez v0, :cond_33

    iget v0, v12, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->health:I

    iget v1, v12, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->maxHealth:I

    if-le v0, v1, :cond_30

    goto :goto_14

    .line 1198
    :cond_30
    iget v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panX:F

    iget v1, v12, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->x:I

    add-int/2addr v1, v10

    int-to-float v1, v1

    mul-float/2addr v1, v11

    add-float/2addr v0, v1

    iget v1, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panY:F

    iget v2, v12, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->y:I

    add-int/2addr v2, v13

    add-int/lit8 v2, v2, -0x14

    int-to-float v2, v2

    mul-float/2addr v2, v11

    add-float v16, v1, v2

    .line 1199
    const/high16 v1, 0x41e00000    # 28.0f

    mul-float v19, v11, v1

    const/high16 v1, 0x40400000    # 3.0f

    mul-float/2addr v1, v11

    .line 1200
    const/high16 v2, 0x40000000    # 2.0f

    div-float v3, v19, v2

    add-float v20, v0, v3

    cmpg-float v2, v20, v15

    if-ltz v2, :cond_32

    sub-float v21, v0, v3

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    cmpl-float v0, v21, v0

    if-gtz v0, :cond_32

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->mapTop()F

    move-result v0

    cmpg-float v0, v16, v0

    if-ltz v0, :cond_32

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    cmpl-float v0, v16, v0

    if-lez v0, :cond_31

    goto :goto_14

    .line 1201
    :cond_31
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v2, -0x1000000

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 1202
    const/high16 v17, 0x3f800000    # 1.0f

    sub-float v2, v21, v17

    sub-float v3, v16, v17

    add-float v4, v20, v17

    add-float v22, v16, v1

    add-float v23, v22, v17

    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move-object/from16 v24, v1

    move v1, v2

    move v2, v3

    move v3, v4

    move/from16 v4, v23

    move-object/from16 v5, v24

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1203
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    const v1, -0x98d2d3

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1204
    iget-object v5, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move/from16 v1, v21

    move/from16 v2, v16

    move/from16 v3, v20

    move/from16 v4, v22

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1205
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    const v1, -0x1cb4b0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 1206
    iget v0, v12, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->health:I

    int-to-float v0, v0

    mul-float v19, v19, v0

    iget v0, v12, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Actor;->maxHealth:I

    int-to-float v0, v0

    div-float v19, v19, v0

    add-float v3, v21, v19

    iget-object v5, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    move/from16 v1, v21

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1208
    const/4 v5, 0x1

    goto/16 :goto_14

    .line 1200
    :cond_32
    const/high16 v17, 0x3f800000    # 1.0f

    const/4 v5, 0x1

    goto/16 :goto_14

    .line 1197
    :cond_33
    const/high16 v17, 0x3f800000    # 1.0f

    const/4 v5, 0x1

    goto/16 :goto_14

    .line 1209
    :cond_34
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->seedTrees:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_15
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_37

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$SeedTree;

    .line 1210
    iget v2, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panX:F

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$SeedTree;->x:I

    int-to-float v3, v3

    mul-float/2addr v3, v11

    add-float/2addr v2, v3

    iget v3, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->panY:F

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$SeedTree;->y:I

    int-to-float v4, v4

    mul-float/2addr v4, v11

    add-float/2addr v3, v4

    .line 1211
    cmpg-float v4, v2, v15

    if-ltz v4, :cond_36

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->getWidth()I

    move-result v4

    int-to-float v4, v4

    cmpl-float v4, v2, v4

    if-gtz v4, :cond_36

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->mapTop()F

    move-result v4

    cmpg-float v4, v3, v4

    if-ltz v4, :cond_36

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->getHeight()I

    move-result v4

    int-to-float v4, v4

    cmpl-float v4, v3, v4

    if-lez v4, :cond_35

    goto :goto_15

    .line 1212
    :cond_35
    const/high16 v4, 0x41c00000    # 24.0f

    mul-float/2addr v4, v11

    const/high16 v5, 0x42400000    # 48.0f

    invoke-direct {v7, v5}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->dp(F)F

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 1213
    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$SeedTree;->icon:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v5, v4

    iget-object v9, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$SeedTree;->icon:Landroid/graphics/Bitmap;

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    int-to-float v9, v9

    div-float/2addr v5, v9

    .line 1214
    iget-object v9, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v10, -0x1

    invoke-virtual {v9, v10}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v9, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v12, 0xff

    invoke-virtual {v9, v12}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 1215
    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$SeedTree;->icon:Landroid/graphics/Bitmap;

    new-instance v9, Landroid/graphics/RectF;

    const/high16 v13, 0x40000000    # 2.0f

    div-float/2addr v5, v13

    sub-float v10, v2, v5

    div-float/2addr v4, v13

    sub-float v12, v3, v4

    add-float/2addr v2, v5

    add-float/2addr v3, v4

    invoke-direct {v9, v10, v12, v2, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v8, v1, v14, v9, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1217
    goto :goto_15

    .line 1211
    :cond_36
    const/high16 v13, 0x40000000    # 2.0f

    goto :goto_15

    .line 1218
    :cond_37
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    .line 1219
    iget-boolean v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->mapOnly:Z

    if-nez v0, :cond_3a

    .line 1220
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x7

    const/16 v2, 0x11

    const/4 v3, 0x2

    invoke-static {v3, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->getWidth()I

    move-result v0

    int-to-float v3, v0

    const/high16 v9, 0x42280000    # 42.0f

    invoke-direct {v7, v9}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->dp(F)F

    move-result v4

    iget-object v5, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    const/4 v2, 0x0

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1221
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v1, 0x2d

    const/16 v2, 0x8e

    invoke-static {v1, v6, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v0, 0x42240000    # 41.0f

    invoke-direct {v7, v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->dp(F)F

    move-result v2

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->getWidth()I

    move-result v0

    int-to-float v3, v0

    invoke-direct {v7, v9}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->dp(F)F

    move-result v4

    iget-object v5, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1222
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->group:I

    if-nez v0, :cond_38

    const-string v0, "Present"

    goto :goto_16

    :cond_38
    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->group:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_39

    const-string v0, "Past"

    goto :goto_16

    :cond_39
    const-string v0, "Interior"

    .line 1223
    :goto_16
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " Room "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    iget-object v2, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;->room:I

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

    iget-object v1, v7, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->message:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1224
    const/high16 v0, 0x41400000    # 12.0f

    invoke-direct {v7, v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->dp(F)F

    move-result v3

    const/high16 v0, 0x41d80000    # 27.0f

    invoke-direct {v7, v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->dp(F)F

    move-result v4

    const/4 v5, -0x1

    const/high16 v6, 0x41600000    # 14.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->label(Landroid/graphics/Canvas;Ljava/lang/String;FFIF)V

    .line 1226
    :cond_3a
    invoke-direct/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->drawItemPopup(Landroid/graphics/Canvas;)V

    .line 1227
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 1067
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->following:Z

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->center()V

    :cond_0
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 1335
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->gestures:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->performClick()Z

    :cond_0
    return v0
.end method

.method public performClick()Z
    .locals 1

    .line 1336
    invoke-super {p0}, Landroid/view/View;->performClick()Z

    const/4 v0, 0x1

    return v0
.end method

.method public setHudEmbedded(Z)V
    .locals 0

    .line 1339
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->embedded:Z

    return-void
.end method

.method public setMapOnly(Z)V
    .locals 1

    .line 80
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->mapOnly:Z

    if-ne v0, p1, :cond_0

    return-void

    .line 81
    :cond_0
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->mapOnly:Z

    .line 82
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView$Update;

    if-eqz p1, :cond_1

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->center()V

    .line 83
    :cond_1
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleages/OracleAgesTrackingView;->invalidate()V

    .line 84
    return-void
.end method
