.class public final Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;
.super Landroid/widget/FrameLayout;
.source "PrecursorTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;,
        Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Geyser;,
        Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;,
        Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;,
        Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;,
        Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;,
        Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Waterfall;,
        Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;,
        Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Region;,
        Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Animation;,
        Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$ActorArt;,
        Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$WarpGate;
    }
.end annotation


# static fields
.field private static final BLUE_ECO:I = 0x8

.field private static final BLUE_VENT_GLOW:Landroid/graphics/PorterDuffColorFilter;

.field private static final BLUE_VENT_SPARK:Landroid/graphics/PorterDuffColorFilter;

.field private static final BLUE_VENT_VALVE_TASK:I = 0x2

.field private static final COLLECTIBLE_CATEGORY_COUNT:I = 0x3

.field private static final COLORS:[I

.field private static final DOOR_CATEGORY:I = 0xb

.field private static final ECO_FILTERS:I = 0x3c0

.field private static final ECO_TINTS:[Landroid/graphics/PorterDuffColorFilter;

.field private static final FILTERS:[Ljava/lang/String;

.field private static final FIRST_ECO:I = 0x6

.field private static final FOLLOW_DISTANCE_METERS:F = 0.04f

.field private static final FOLLOW_SAMPLE_NANOS:J = 0xee6b280L

.field private static final GEYSERS:[Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Geyser;

.field private static final GEYSER_BURST:I = 0x546

.field private static final GEYSER_LIFETIME:I = 0x258

.field private static final GEYSER_PERIOD:I = 0x12c0

.field private static final GREEN_ECO:I = 0x9

.field private static final GREEN_VENT_GLOW:Landroid/graphics/PorterDuffColorFilter;

.field private static final GREEN_VENT_SPARK:Landroid/graphics/PorterDuffColorFilter;

.field private static final HUD_ALL:I

.field private static final HUD_MAP_NAME:I = 0x3

.field private static final HUD_OPTIONS:[Ljava/lang/String;

.field private static final HUD_PLAYER:I = 0x5

.field private static final HUD_SWITCH_MAP:I = 0x4

.field static final LIQUID_ROOT:Ljava/lang/String; = "jak_precursor_liquids/"

.field private static final LOCATION_FILTERS:I = 0xc00

.field private static final MAP_ROOT:Ljava/lang/String; = "games/jak_precursor_legacy_ps2/maps/"

.field private static final MIN_TOP_DOWN_ZOOM:F = 0.5f

.field private static final POSITION_EPSILON_METERS:F = 0.015f

.field private static final POSITION_PERIOD_NANOS:J = 0xfe502bL

.field private static final REWARD_EVENTS:I = 0x1000

.field private static final SHOW_COLLECTED:I = 0x20

.field static final STRUCTURE_ROOT:Ljava/lang/String; = "jak_precursor_structures/"

.field private static final TERRAIN_ZOOM_PREF:Ljava/lang/String; = "terrain_zoom"

.field private static final TOP_DOWN_ZOOM_PREF:Ljava/lang/String; = "top_down_zoom"

.field static final TRANSITION_ROOT:Ljava/lang/String; = "jak_precursor_transitions/"

.field private static final VENT_ADDITIVE:Landroid/graphics/PorterDuffXfermode;

.field private static final VENT_CATEGORY:I = 0xa


# instance fields
.field private volatile active:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;

.field private final bitmapBounds:Landroid/graphics/RectF;

.field private clearForeground:Z

.field private final counts:Landroid/widget/TextView;

.field private detected:Z

.field private volatile dotPlayerMarker:Z

.field private dragX:F

.field private dragY:F

.field private volatile filters:I

.field private followPosition:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

.field private followPositionAt:J

.field private final heading:Landroid/widget/FrameLayout;

.field private hudParts:I

.field private final map:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

.field private final paint:Landroid/graphics/Paint;

.field private volatile pending:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

.field private playerMarkerSize:I

.field private final posted:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private preferTerrain:Z

.field private preferWorld:Z

.field private final preferences:Landroid/content/SharedPreferences;

.field private previousSummary:Ljava/lang/String;

.field private previousTitle:Ljava/lang/String;

.field private final regionName:Landroid/widget/TextView;

.field private final regionPicker:Landroid/widget/TextView;

.field private showingTerrain:Z

.field private shown:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

.field private sprites:[Landroid/graphics/Bitmap;

.field private terrain:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

.field private touchingMap:Z

.field private volatile turnWithCamera:Z

.field private ventSprites:[Landroid/graphics/Bitmap;

.field private final viewMode:Landroid/widget/TextView;

.field private final world:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

.field private final worldItems:Landroid/widget/TextView;

.field private final worldMode:Landroid/widget/TextView;

.field private worldReady:Z

.field private zoom:F

.field private zoomAnchor:Landroid/graphics/PointF;


# direct methods
.method public static synthetic $r8$lambda$MdJvnnkm_5TuYNpp_D_JIrZ6630(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)V
    .locals 0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->present()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 13

    .line 52
    const-string v11, "Doors"

    const-string v12, "Reward events"

    const-string v0, "Precursor orbs"

    const-string v1, "Power cells"

    const-string v2, "Scout flies"

    const-string v3, "NPCs"

    const-string v4, "Enemies"

    const-string v5, "Show collected"

    const-string v6, "Yellow Eco"

    const-string v7, "Red Eco"

    const-string v8, "Blue Eco"

    const-string v9, "Green Eco"

    const-string v10, "Eco vents"

    filled-new-array/range {v0 .. v12}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->FILTERS:[Ljava/lang/String;

    .line 56
    const-string v5, "Switch Map"

    const-string v6, "Player marker"

    const-string v1, "Precursor orb count"

    const-string v2, "Power cell count"

    const-string v3, "Scout fly count"

    const-string v4, "Map name"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->HUD_OPTIONS:[Ljava/lang/String;

    .line 62
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->HUD_OPTIONS:[Ljava/lang/String;

    array-length v0, v0

    const/4 v1, 0x1

    shl-int v0, v1, v0

    sub-int/2addr v0, v1

    sput v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->HUD_ALL:I

    .line 69
    new-instance v0, Landroid/graphics/PorterDuffColorFilter;

    const v2, -0xa76301

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, v2, v3}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->BLUE_VENT_GLOW:Landroid/graphics/PorterDuffColorFilter;

    .line 70
    new-instance v0, Landroid/graphics/PorterDuffColorFilter;

    const v2, -0x190901

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, v2, v3}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->BLUE_VENT_SPARK:Landroid/graphics/PorterDuffColorFilter;

    .line 71
    new-instance v0, Landroid/graphics/PorterDuffColorFilter;

    const v2, -0xac37dc

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, v2, v3}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->GREEN_VENT_GLOW:Landroid/graphics/PorterDuffColorFilter;

    .line 72
    new-instance v0, Landroid/graphics/PorterDuffColorFilter;

    const v2, -0x4500af

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, v2, v3}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->GREEN_VENT_SPARK:Landroid/graphics/PorterDuffColorFilter;

    .line 73
    new-instance v0, Landroid/graphics/PorterDuffXfermode;

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->ADD:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, v2}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->VENT_ADDITIVE:Landroid/graphics/PorterDuffXfermode;

    .line 85
    const/4 v0, 0x4

    new-array v0, v0, [Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Geyser;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Geyser;

    const v3, 0x446380ff

    const/16 v4, 0x122a

    const v5, -0x3b71bf88

    const v6, 0x40f0bfdd

    invoke-direct {v2, v5, v6, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Geyser;-><init>(FFFI)V

    const/4 v3, 0x0

    aput-object v2, v0, v3

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Geyser;

    const v3, 0x446d70e9

    const/16 v4, 0xd7a

    const v5, -0x3b64ff73

    const v6, 0x41797ffa

    invoke-direct {v2, v5, v6, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Geyser;-><init>(FFFI)V

    aput-object v2, v0, v1

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Geyser;

    const v2, 0x4486983a

    const/16 v3, 0x41a

    const v4, -0x3b5b0980

    const v5, 0x418f93b3

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Geyser;-><init>(FFFI)V

    const/4 v2, 0x2

    aput-object v1, v0, v2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Geyser;

    const v2, 0x44854109

    const/16 v3, 0x8ca

    const v4, -0x3b7667d1

    const v5, 0x3fb70d4f

    invoke-direct {v1, v4, v5, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Geyser;-><init>(FFFI)V

    const/4 v2, 0x3

    aput-object v1, v0, v2

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->GEYSERS:[Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Geyser;

    .line 92
    const/16 v0, 0xc

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->COLORS:[I

    .line 95
    nop

    .line 96
    const/4 v0, 0x6

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->ecoTint(I)Landroid/graphics/PorterDuffColorFilter;

    move-result-object v0

    const/4 v1, 0x7

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->ecoTint(I)Landroid/graphics/PorterDuffColorFilter;

    move-result-object v1

    const/16 v2, 0x8

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->ecoTint(I)Landroid/graphics/PorterDuffColorFilter;

    move-result-object v2

    const/16 v3, 0x9

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->ecoTint(I)Landroid/graphics/PorterDuffColorFilter;

    move-result-object v3

    filled-new-array {v0, v1, v2, v3}, [Landroid/graphics/PorterDuffColorFilter;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->ECO_TINTS:[Landroid/graphics/PorterDuffColorFilter;

    .line 95
    return-void

    nop

    :array_0
    .array-data 4
        -0x4ea8
        -0x931d06
        -0x2787
        0x0
        0x0
        0x0
        -0x26b4
        -0x9b90
        -0xa73a01
        -0x941c91
        0x0
        -0x123062
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 16

    .line 134
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {p0 .. p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 114
    new-instance v2, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->posted:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 115
    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->bitmapBounds:Landroid/graphics/RectF;

    .line 116
    new-instance v2, Landroid/graphics/Paint;

    const/4 v3, 0x3

    invoke-direct {v2, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->paint:Landroid/graphics/Paint;

    .line 122
    const-string v2, ""

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->previousSummary:Ljava/lang/String;

    .line 123
    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->previousTitle:Ljava/lang/String;

    .line 135
    const-string v2, "jak_precursor_companion"

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->preferences:Landroid/content/SharedPreferences;

    .line 136
    const-string v2, "top_down_zoom"

    const/high16 v5, 0x3f000000    # 0.5f

    invoke-direct {v0, v2, v5}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->savedZoom(Ljava/lang/String;F)F

    move-result v2

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->zoom:F

    .line 137
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->preferences:Landroid/content/SharedPreferences;

    const-string v5, "categories"

    const/4 v6, 0x7

    invoke-interface {v2, v5, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    and-int/2addr v2, v6

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->preferences:Landroid/content/SharedPreferences;

    .line 138
    const-string v6, "actor_categories"

    const/16 v7, 0x18

    invoke-interface {v5, v6, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    and-int/2addr v5, v7

    or-int/2addr v2, v5

    .line 139
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->preferences:Landroid/content/SharedPreferences;

    const-string v6, "show_collected"

    invoke-interface {v5, v6, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_0

    const/16 v5, 0x20

    goto :goto_0

    :cond_0
    move v5, v4

    :goto_0
    or-int/2addr v2, v5

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->preferences:Landroid/content/SharedPreferences;

    .line 140
    const-string v6, "eco_categories"

    const/16 v7, 0x3c0

    invoke-interface {v5, v6, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    and-int/2addr v5, v7

    or-int/2addr v2, v5

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->preferences:Landroid/content/SharedPreferences;

    .line 141
    const-string v6, "location_categories"

    const/16 v7, 0xc00

    invoke-interface {v5, v6, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    and-int/2addr v5, v7

    or-int/2addr v2, v5

    .line 142
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->preferences:Landroid/content/SharedPreferences;

    const-string v6, "reward_events"

    const/4 v7, 0x1

    invoke-interface {v5, v6, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    if-eqz v5, :cond_1

    const/16 v5, 0x1000

    goto :goto_1

    :cond_1
    move v5, v4

    :goto_1
    or-int/2addr v2, v5

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->filters:I

    .line 143
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->preferences:Landroid/content/SharedPreferences;

    const-string v5, "hud_parts"

    sget v6, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->HUD_ALL:I

    invoke-interface {v2, v5, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->hudParts:I

    .line 144
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->preferences:Landroid/content/SharedPreferences;

    const-string v5, "player_marker_size"

    invoke-interface {v2, v5, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v7, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->playerMarkerSize:I

    .line 145
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->preferences:Landroid/content/SharedPreferences;

    const-string v3, "player_marker_dot"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dotPlayerMarker:Z

    .line 146
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->preferences:Landroid/content/SharedPreferences;

    const-string v3, "clear_foreground"

    invoke-interface {v2, v3, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->clearForeground:Z

    .line 147
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->preferences:Landroid/content/SharedPreferences;

    const-string v3, "terrain"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->preferTerrain:Z

    .line 148
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->preferences:Landroid/content/SharedPreferences;

    const-string v3, "world_map"

    invoke-interface {v2, v3, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->preferWorld:Z

    .line 149
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->preferences:Landroid/content/SharedPreferences;

    const-string v3, "turn_with_camera"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->turnWithCamera:Z

    .line 150
    const v2, -0xfdf8ef

    invoke-virtual {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->setBackgroundColor(I)V

    .line 151
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    invoke-direct {v2, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;-><init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;Landroid/content/Context;)V

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->map:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    .line 152
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->map:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v3, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 153
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$1;

    invoke-direct {v3, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)V

    invoke-direct {v2, v1, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;-><init>(Landroid/content/Context;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Listener;)V

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->world:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    .line 161
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->world:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    const-string v3, "map_direct_control"

    invoke-virtual {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->setTag(Ljava/lang/Object;)V

    .line 162
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->world:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    const/16 v6, 0x8

    invoke-virtual {v2, v6}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->setVisibility(I)V

    .line 163
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->world:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v8, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v8}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 165
    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->heading:Landroid/widget/FrameLayout;

    .line 166
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->heading:Landroid/widget/FrameLayout;

    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v8, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v8}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 168
    const/16 v2, 0xd

    invoke-static {v1, v2, v5}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->label(Landroid/content/Context;II)Landroid/widget/TextView;

    move-result-object v8

    iput-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->counts:Landroid/widget/TextView;

    .line 169
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->counts:Landroid/widget/TextView;

    const v9, 0x800013

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setGravity(I)V

    .line 170
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->counts:Landroid/widget/TextView;

    const/high16 v9, 0x41000000    # 8.0f

    invoke-direct {v0, v9}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dp(F)I

    move-result v10

    const/high16 v11, 0x40a00000    # 5.0f

    invoke-direct {v0, v11}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dp(F)I

    move-result v12

    invoke-direct {v0, v9}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dp(F)I

    move-result v13

    invoke-direct {v0, v11}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dp(F)I

    move-result v11

    invoke-virtual {v8, v10, v12, v13, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 171
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->counts:Landroid/widget/TextView;

    const/high16 v10, 0x40000000    # 2.0f

    invoke-direct {v0, v10}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dp(F)I

    move-result v11

    int-to-float v11, v11

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v0, v12}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dp(F)I

    move-result v13

    int-to-float v13, v13

    const/4 v14, 0x0

    const v15, -0x19fdf8ef

    invoke-virtual {v8, v11, v14, v13, v15}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 172
    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v11, 0x33

    const/4 v13, -0x2

    invoke-direct {v8, v13, v13, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 173
    invoke-direct {v0, v9}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dp(F)I

    move-result v11

    invoke-direct {v0, v9}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dp(F)I

    move-result v6

    const/high16 v7, 0x43140000    # 148.0f

    invoke-direct {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dp(F)I

    move-result v7

    invoke-virtual {v8, v11, v6, v7, v4}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 174
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->heading:Landroid/widget/FrameLayout;

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->counts:Landroid/widget/TextView;

    invoke-virtual {v6, v7, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 176
    const/16 v6, 0x10

    invoke-static {v1, v6, v5}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->label(Landroid/content/Context;II)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->regionName:Landroid/widget/TextView;

    .line 177
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->regionName:Landroid/widget/TextView;

    invoke-virtual {v5}, Landroid/widget/TextView;->setSingleLine()V

    .line 178
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->regionName:Landroid/widget/TextView;

    sget-object v6, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 179
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->regionName:Landroid/widget/TextView;

    invoke-direct {v0, v9}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dp(F)I

    move-result v6

    const/high16 v7, 0x40800000    # 4.0f

    invoke-direct {v0, v7}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dp(F)I

    move-result v7

    invoke-direct {v0, v9}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dp(F)I

    move-result v8

    const/high16 v11, 0x40800000    # 4.0f

    invoke-direct {v0, v11}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dp(F)I

    move-result v11

    invoke-virtual {v5, v6, v7, v8, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 180
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->regionName:Landroid/widget/TextView;

    invoke-direct {v0, v10}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dp(F)I

    move-result v6

    int-to-float v6, v6

    invoke-direct {v0, v12}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dp(F)I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v5, v6, v14, v7, v15}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 181
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v6, 0x53

    invoke-direct {v5, v13, v13, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 182
    invoke-direct {v0, v9}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dp(F)I

    move-result v6

    invoke-direct {v0, v9}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dp(F)I

    move-result v7

    invoke-direct {v0, v9}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dp(F)I

    move-result v8

    invoke-virtual {v5, v6, v4, v7, v8}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 183
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->heading:Landroid/widget/FrameLayout;

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->regionName:Landroid/widget/TextView;

    invoke-virtual {v6, v7, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 185
    const v5, -0x391801

    invoke-static {v1, v2, v5}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->label(Landroid/content/Context;II)Landroid/widget/TextView;

    move-result-object v6

    iput-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->viewMode:Landroid/widget/TextView;

    .line 186
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->viewMode:Landroid/widget/TextView;

    const-string v7, "Switch Map"

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 187
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->viewMode:Landroid/widget/TextView;

    const/4 v7, 0x2

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 188
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->viewMode:Landroid/widget/TextView;

    const-string v7, "Switch Map"

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 189
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->viewMode:Landroid/widget/TextView;

    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 190
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->viewMode:Landroid/widget/TextView;

    const/16 v7, 0x11

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 191
    new-instance v6, Landroid/util/TypedValue;

    invoke-direct {v6}, Landroid/util/TypedValue;-><init>()V

    .line 192
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v8

    const v10, 0x101030e

    const/4 v11, 0x1

    invoke-virtual {v8, v10, v6, v11}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result v8

    if-eqz v8, :cond_2

    .line 193
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->viewMode:Landroid/widget/TextView;

    iget v10, v6, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 195
    :cond_2
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->viewMode:Landroid/widget/TextView;

    const/16 v10, 0x8

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setVisibility(I)V

    .line 196
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->viewMode:Landroid/widget/TextView;

    new-instance v10, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$$ExternalSyntheticLambda10;

    invoke-direct {v10, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$$ExternalSyntheticLambda10;-><init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)V

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 197
    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v10, 0x42700000    # 60.0f

    invoke-direct {v0, v10}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dp(F)I

    move-result v11

    invoke-direct {v0, v10}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dp(F)I

    move-result v12

    const/16 v13, 0x35

    invoke-direct {v8, v11, v12, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 198
    invoke-direct {v0, v9}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dp(F)I

    move-result v11

    invoke-direct {v0, v9}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dp(F)I

    move-result v12

    invoke-virtual {v8, v4, v11, v12, v4}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 199
    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->heading:Landroid/widget/FrameLayout;

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->viewMode:Landroid/widget/TextView;

    invoke-virtual {v11, v12, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 201
    invoke-static {v1, v2, v5}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->label(Landroid/content/Context;II)Landroid/widget/TextView;

    move-result-object v8

    iput-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->worldMode:Landroid/widget/TextView;

    .line 202
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->worldMode:Landroid/widget/TextView;

    const-string v11, "World Map"

    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 203
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->worldMode:Landroid/widget/TextView;

    const-string v11, "World Map"

    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 204
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->worldMode:Landroid/widget/TextView;

    invoke-virtual {v8, v3}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 205
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->worldMode:Landroid/widget/TextView;

    invoke-virtual {v8, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 206
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->worldMode:Landroid/widget/TextView;

    const/4 v11, 0x2

    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 207
    iget v8, v6, Landroid/util/TypedValue;->resourceId:I

    if-eqz v8, :cond_3

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->worldMode:Landroid/widget/TextView;

    iget v11, v6, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 208
    :cond_3
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->worldMode:Landroid/widget/TextView;

    new-instance v11, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$$ExternalSyntheticLambda11;

    invoke-direct {v11, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$$ExternalSyntheticLambda11;-><init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)V

    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 212
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->worldMode:Landroid/widget/TextView;

    const/16 v11, 0x8

    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setVisibility(I)V

    .line 213
    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v11, 0x42900000    # 72.0f

    invoke-direct {v0, v11}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dp(F)I

    move-result v11

    invoke-direct {v0, v10}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dp(F)I

    move-result v10

    const/16 v12, 0x35

    invoke-direct {v8, v11, v10, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 214
    invoke-direct {v0, v9}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dp(F)I

    move-result v10

    const/high16 v11, 0x42880000    # 68.0f

    invoke-direct {v0, v11}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dp(F)I

    move-result v11

    invoke-virtual {v8, v4, v10, v11, v4}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 215
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->heading:Landroid/widget/FrameLayout;

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->worldMode:Landroid/widget/TextView;

    invoke-virtual {v10, v11, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 217
    invoke-static {v1, v2, v5}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->label(Landroid/content/Context;II)Landroid/widget/TextView;

    move-result-object v8

    iput-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->regionPicker:Landroid/widget/TextView;

    .line 218
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->regionPicker:Landroid/widget/TextView;

    const-string v10, "Regions"

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 219
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->regionPicker:Landroid/widget/TextView;

    invoke-virtual {v8, v3}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 220
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->regionPicker:Landroid/widget/TextView;

    invoke-virtual {v8, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 221
    iget v8, v6, Landroid/util/TypedValue;->resourceId:I

    if-eqz v8, :cond_4

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->regionPicker:Landroid/widget/TextView;

    iget v10, v6, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 222
    :cond_4
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->regionPicker:Landroid/widget/TextView;

    new-instance v10, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$$ExternalSyntheticLambda12;

    invoke-direct {v10, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$$ExternalSyntheticLambda12;-><init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)V

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 223
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->regionPicker:Landroid/widget/TextView;

    const/16 v10, 0x8

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setVisibility(I)V

    .line 224
    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v10, 0x42900000    # 72.0f

    invoke-direct {v0, v10}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dp(F)I

    move-result v10

    const/high16 v11, 0x42400000    # 48.0f

    invoke-direct {v0, v11}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dp(F)I

    move-result v11

    const/16 v12, 0x55

    invoke-direct {v8, v10, v11, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 225
    invoke-direct {v0, v9}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dp(F)I

    move-result v10

    invoke-direct {v0, v9}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dp(F)I

    move-result v11

    invoke-virtual {v8, v4, v4, v10, v11}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 226
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->heading:Landroid/widget/FrameLayout;

    iget-object v11, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->regionPicker:Landroid/widget/TextView;

    invoke-virtual {v10, v11, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 228
    invoke-static {v1, v2, v5}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->label(Landroid/content/Context;II)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->worldItems:Landroid/widget/TextView;

    .line 229
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->worldItems:Landroid/widget/TextView;

    const-string v2, "Items"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 230
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->worldItems:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 231
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->worldItems:Landroid/widget/TextView;

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 232
    iget v1, v6, Landroid/util/TypedValue;->resourceId:I

    if-eqz v1, :cond_5

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->worldItems:Landroid/widget/TextView;

    iget v2, v6, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackgroundResource(I)V

    .line 233
    :cond_5
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->worldItems:Landroid/widget/TextView;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$$ExternalSyntheticLambda13;

    invoke-direct {v2, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$$ExternalSyntheticLambda13;-><init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 234
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->worldItems:Landroid/widget/TextView;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 235
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v2, 0x42600000    # 56.0f

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dp(F)I

    move-result v2

    const/high16 v3, 0x42400000    # 48.0f

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dp(F)I

    move-result v3

    const/16 v5, 0x55

    invoke-direct {v1, v2, v3, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 236
    const/high16 v2, 0x42a00000    # 80.0f

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dp(F)I

    move-result v2

    invoke-direct {v0, v9}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dp(F)I

    move-result v3

    invoke-virtual {v1, v4, v4, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 237
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->heading:Landroid/widget/FrameLayout;

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->worldItems:Landroid/widget/TextView;

    invoke-virtual {v2, v3, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 238
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->heading:Landroid/widget/FrameLayout;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 239
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->counts:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 240
    return-void
.end method

.method static synthetic access$000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)V
    .locals 0

    .line 47
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->updateSummary()V

    return-void
.end method

.method static synthetic access$100(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->map:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)F
    .locals 0

    .line 47
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dragX:F

    return p0
.end method

.method static synthetic access$1102(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;F)F
    .locals 0

    .line 47
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dragX:F

    return p1
.end method

.method static synthetic access$1124(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;F)F
    .locals 1

    .line 47
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dragX:F

    sub-float/2addr v0, p1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dragX:F

    return v0
.end method

.method static synthetic access$1200(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)F
    .locals 0

    .line 47
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dragY:F

    return p0
.end method

.method static synthetic access$1202(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;F)F
    .locals 0

    .line 47
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dragY:F

    return p1
.end method

.method static synthetic access$1224(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;F)F
    .locals 1

    .line 47
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dragY:F

    sub-float/2addr v0, p1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dragY:F

    return v0
.end method

.method static synthetic access$1300(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Z
    .locals 0

    .line 47
    iget-boolean p0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->showingTerrain:Z

    return p0
.end method

.method static synthetic access$1500(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->terrain:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    return-object p0
.end method

.method static synthetic access$1600(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)V
    .locals 0

    .line 47
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->saveZoom()V

    return-void
.end method

.method static synthetic access$1702(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;Z)Z
    .locals 0

    .line 47
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->touchingMap:Z

    return p1
.end method

.method static synthetic access$1800(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Z
    .locals 0

    .line 47
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->isWorldShown()Z

    move-result p0

    return p0
.end method

.method static synthetic access$1900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->world:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    return-object p0
.end method

.method static synthetic access$2000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;F)I
    .locals 0

    .line 47
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dp(F)I

    move-result p0

    return p0
.end method

.method static synthetic access$2100(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;)Z
    .locals 0

    .line 47
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->enabled(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$2200(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;)I
    .locals 0

    .line 47
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->status(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;)I

    move-result p0

    return p0
.end method

.method static synthetic access$2300(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;I)Z
    .locals 0

    .line 47
    invoke-direct {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->markerVisible(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;I)Z

    move-result p0

    return p0
.end method

.method static synthetic access$2402(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;
    .locals 0

    .line 47
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->followPosition:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    return-object p1
.end method

.method static synthetic access$2502(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;J)J
    .locals 0

    .line 47
    iput-wide p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->followPositionAt:J

    return-wide p1
.end method

.method static synthetic access$2600(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Z
    .locals 0

    .line 47
    iget-boolean p0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->worldReady:Z

    return p0
.end method

.method static synthetic access$2700(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)V
    .locals 0

    .line 47
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->showWorldMap()V

    return-void
.end method

.method static synthetic access$2800(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)[Landroid/graphics/Bitmap;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->sprites:[Landroid/graphics/Bitmap;

    return-object p0
.end method

.method static synthetic access$2900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/Paint;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->paint:Landroid/graphics/Paint;

    return-object p0
.end method

.method static synthetic access$300(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;)V
    .locals 0

    .line 47
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->showPoint(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;)V

    return-void
.end method

.method static synthetic access$3000()[I
    .locals 1

    .line 47
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->COLORS:[I

    return-object v0
.end method

.method static synthetic access$3100(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)[Landroid/graphics/Bitmap;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->ventSprites:[Landroid/graphics/Bitmap;

    return-object p0
.end method

.method static synthetic access$3200()[Landroid/graphics/PorterDuffColorFilter;
    .locals 1

    .line 47
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->ECO_TINTS:[Landroid/graphics/PorterDuffColorFilter;

    return-object v0
.end method

.method static synthetic access$3300()Landroid/graphics/PorterDuffColorFilter;
    .locals 1

    .line 47
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->GREEN_VENT_GLOW:Landroid/graphics/PorterDuffColorFilter;

    return-object v0
.end method

.method static synthetic access$3400()Landroid/graphics/PorterDuffColorFilter;
    .locals 1

    .line 47
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->BLUE_VENT_GLOW:Landroid/graphics/PorterDuffColorFilter;

    return-object v0
.end method

.method static synthetic access$3500()Landroid/graphics/PorterDuffColorFilter;
    .locals 1

    .line 47
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->GREEN_VENT_SPARK:Landroid/graphics/PorterDuffColorFilter;

    return-object v0
.end method

.method static synthetic access$3600()Landroid/graphics/PorterDuffColorFilter;
    .locals 1

    .line 47
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->BLUE_VENT_SPARK:Landroid/graphics/PorterDuffColorFilter;

    return-object v0
.end method

.method static synthetic access$3700()Landroid/graphics/PorterDuffXfermode;
    .locals 1

    .line 47
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->VENT_ADDITIVE:Landroid/graphics/PorterDuffXfermode;

    return-object v0
.end method

.method static synthetic access$3800()[Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Geyser;
    .locals 1

    .line 47
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->GEYSERS:[Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Geyser;

    return-object v0
.end method

.method static synthetic access$3900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)I
    .locals 0

    .line 47
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->filters:I

    return p0
.end method

.method static synthetic access$4000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)F
    .locals 0

    .line 47
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->cameraHeading()F

    move-result p0

    return p0
.end method

.method static synthetic access$4100(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/RectF;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->bitmapBounds:Landroid/graphics/RectF;

    return-object p0
.end method

.method static synthetic access$4200(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;I)Z
    .locals 0

    .line 47
    invoke-direct {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->collected(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;I)Z

    move-result p0

    return p0
.end method

.method static synthetic access$4300(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;I)Z
    .locals 0

    .line 47
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->showHudPart(I)Z

    move-result p0

    return p0
.end method

.method static synthetic access$4400(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)I
    .locals 0

    .line 47
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->playerMarkerSize:I

    return p0
.end method

.method static synthetic access$4500(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Z
    .locals 0

    .line 47
    iget-boolean p0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dotPlayerMarker:Z

    return p0
.end method

.method static synthetic access$700(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    return-object p0
.end method

.method static synthetic access$800(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)F
    .locals 0

    .line 47
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->zoom:F

    return p0
.end method

.method static synthetic access$802(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;F)F
    .locals 0

    .line 47
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->zoom:F

    return p1
.end method

.method static synthetic access$900(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)Landroid/graphics/PointF;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->zoomAnchor:Landroid/graphics/PointF;

    return-object p0
.end method

.method static synthetic access$902(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;Landroid/graphics/PointF;)Landroid/graphics/PointF;
    .locals 0

    .line 47
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->zoomAnchor:Landroid/graphics/PointF;

    return-object p1
.end method

.method private cameraHeading()F
    .locals 1

    .line 432
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->turnWithCamera:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->cameraYaw:F

    goto :goto_0

    :cond_0
    const/high16 v0, 0x7fc00000    # Float.NaN

    :goto_0
    return v0
.end method

.method private collected(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;I)Z
    .locals 2

    .line 845
    const/4 v0, 0x1

    if-eq p2, v0, :cond_1

    const/4 v1, 0x0

    if-gez p2, :cond_0

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->preferences:Landroid/content/SharedPreferences;

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->manualKey(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    :cond_1
    :goto_0
    return v0
.end method

.method private dp(F)I
    .locals 1

    .line 247
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private static ecoTint(I)Landroid/graphics/PorterDuffColorFilter;
    .locals 2

    .line 243
    new-instance v0, Landroid/graphics/PorterDuffColorFilter;

    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->COLORS:[I

    aget p0, v1, p0

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v0, p0, v1}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    return-object v0
.end method

.method private enabled(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;)Z
    .locals 3

    .line 836
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->filters:I

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->category:I

    const/4 v2, 0x1

    shl-int v1, v2, v1

    and-int/2addr v0, v1

    if-eqz v0, :cond_1

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->rewardTasks:[I

    if-eqz p1, :cond_0

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->filters:I

    and-int/lit16 p1, p1, 0x1000

    if-eqz p1, :cond_1

    :cond_0
    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    return v2
.end method

.method private isWorldShown()Z
    .locals 1

    .line 479
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->world:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static label(Landroid/content/Context;II)Landroid/widget/TextView;
    .locals 1

    .line 251
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 252
    int-to-float p0, p1

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 253
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 254
    const/16 p0, 0x10

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setGravity(I)V

    .line 255
    return-object v0
.end method

.method static synthetic lambda$onDetachedFromWindow$5(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;)V
    .locals 1

    .line 284
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->memory:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->memory:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->close()V

    .line 285
    :cond_0
    return-void
.end method

.method static synthetic lambda$pickWorldRegion$7(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;)I
    .locals 0

    .line 514
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->name:Ljava/lang/String;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->name:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private static line(Ljava/lang/StringBuilder;Ljava/lang/String;II)V
    .locals 1

    .line 791
    if-nez p2, :cond_0

    return-void

    .line 792
    :cond_0
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_1

    const/16 v0, 0xa

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 793
    :cond_1
    if-ltz p3, :cond_4

    if-le p3, p2, :cond_2

    goto :goto_0

    .line 794
    :cond_2
    if-ne p3, p2, :cond_3

    const-string p2, "All "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object p2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, p2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " collected"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 795
    :cond_3
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " remaining: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sub-int/2addr p2, p3

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 793
    :cond_4
    :goto_0
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " remaining unavailable"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 796
    :goto_1
    return-void
.end method

.method private localOrbs(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;)I
    .locals 7

    .line 780
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->claimed:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    .line 781
    :cond_0
    nop

    .line 782
    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->orbSources:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;

    .line 783
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->claimed:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->id:I

    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->kind:Ljava/lang/String;

    iget v6, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->count:I

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->bit:I

    invoke-virtual {v3, v4, v5, v6, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;->collected(ILjava/lang/String;II)I

    move-result v2

    .line 784
    if-gez v2, :cond_1

    return v1

    .line 785
    :cond_1
    add-int/2addr v0, v2

    .line 786
    goto :goto_0

    .line 787
    :cond_2
    return v0
.end method

.method private manualKey(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;)Ljava/lang/String;
    .locals 2

    .line 841
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "manual_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->id:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private markerVisible(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;I)Z
    .locals 4

    .line 853
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->category:I

    const/4 v1, 0x6

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-lt v0, v1, :cond_0

    if-nez p2, :cond_2

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->showCollected()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-direct {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->collected(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;I)Z

    move-result p1

    if-nez p1, :cond_2

    :cond_1
    :goto_0
    move v2, v3

    :cond_2
    return v2
.end method

.method private static near(FF)Z
    .locals 0

    .line 424
    sub-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0

    const p1, 0x3c75c28f    # 0.015f

    cmpg-float p0, p0, p1

    if-gez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private pickWorldRegion()V
    .locals 4

    .line 511
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;

    .line 512
    if-eqz v0, :cond_2

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->atlas:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;

    if-eqz v1, :cond_2

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->isWorldShown()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 513
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->atlas:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->worldEntries:Ljava/util/List;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 514
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$$ExternalSyntheticLambda5;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$$ExternalSyntheticLambda5;-><init>()V

    invoke-interface {v1, v0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 515
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/CharSequence;

    .line 516
    const/4 v2, 0x0

    :goto_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_1

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->name:Ljava/lang/String;

    aput-object v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 517
    :cond_1
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 518
    const-string v3, "Regions"

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$$ExternalSyntheticLambda6;

    invoke-direct {v3, p0, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$$ExternalSyntheticLambda6;-><init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;Ljava/util/List;)V

    .line 519
    invoke-virtual {v2, v0, v3}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 520
    const-string v1, "Cancel"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 521
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 517
    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/PopupTheme;->show(Landroid/app/Dialog;)V

    .line 522
    return-void

    .line 512
    :cond_2
    :goto_1
    return-void
.end method

.method private playerMarkerSizeText()Ljava/lang/String;
    .locals 2

    .line 655
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Player icon size  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->playerMarkerSize:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\u00d7"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private poll(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;)V
    .locals 21

    .line 306
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;

    if-ne v2, v0, :cond_20

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->isShown()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_f

    .line 308
    :cond_0
    :try_start_0
    iget v0, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->filters:I

    and-int/lit16 v0, v0, 0x400

    const/4 v4, 0x1

    if-eqz v0, :cond_1

    move v5, v4

    goto :goto_0

    :cond_1
    const/4 v5, 0x0

    .line 309
    :goto_0
    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->state:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;

    iget-boolean v6, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->turnWithCamera:Z

    iget-object v7, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->scene:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;

    if-eqz v7, :cond_4

    if-eqz v5, :cond_2

    iget-object v7, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->scene:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;

    iget-object v7, v7, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->blueVentIds:[I

    array-length v7, v7

    if-gtz v7, :cond_3

    :cond_2
    iget-object v7, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->scene:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;

    iget-object v7, v7, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->waterfalls:[Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Waterfall;

    array-length v7, v7

    if-lez v7, :cond_4

    :cond_3
    move v7, v4

    goto :goto_1

    :cond_4
    const/4 v7, 0x0

    :goto_1
    iget-boolean v8, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dotPlayerMarker:Z

    if-nez v8, :cond_5

    move v8, v4

    goto :goto_2

    :cond_5
    const/4 v8, 0x0

    :goto_2
    invoke-virtual {v0, v6, v7, v8, v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->read(ZZZZ)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    move-result-object v11

    .line 312
    if-nez v11, :cond_6

    return-void

    .line 313
    :cond_6
    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->atlas:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->scenes:Ljava/util/Map;

    iget-object v6, v11, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->scene:Ljava/lang/String;

    invoke-interface {v0, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;

    .line 314
    if-nez v10, :cond_7

    return-void

    .line 315
    :cond_7
    iget v0, v11, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->x:F

    invoke-virtual {v10, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->px(F)F

    move-result v0

    iget v6, v11, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->z:F

    invoke-virtual {v10, v6}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->pz(F)F

    move-result v6

    .line 316
    iget v7, v10, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->width:I

    neg-int v7, v7

    int-to-float v7, v7

    const v8, 0x3dcccccd    # 0.1f

    mul-float/2addr v7, v8

    cmpg-float v7, v0, v7

    if-ltz v7, :cond_1f

    iget v7, v10, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->height:I

    neg-int v7, v7

    int-to-float v7, v7

    mul-float/2addr v7, v8

    cmpg-float v7, v6, v7

    if-ltz v7, :cond_1f

    iget v7, v10, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->width:I

    int-to-float v7, v7

    const v8, 0x3f8ccccd    # 1.1f

    mul-float/2addr v7, v8

    cmpl-float v0, v0, v7

    if-gtz v0, :cond_1f

    iget v0, v10, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->height:I

    int-to-float v0, v0

    mul-float/2addr v0, v8

    cmpl-float v0, v6, v0

    if-lez v0, :cond_8

    goto/16 :goto_d

    .line 318
    :cond_8
    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->scene:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;

    if-eq v10, v0, :cond_9

    .line 319
    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->atlas:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;

    invoke-virtual {v0, v10}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->bitmap(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->bitmap:Landroid/graphics/Bitmap;

    .line 320
    iput-object v10, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->scene:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;

    .line 321
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    iput-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->inactiveEco:Ljava/util/Set;

    .line 322
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->blueVentStates:Ljava/util/Map;

    .line 323
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    iput-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->brokenCrates:Ljava/util/Set;

    .line 324
    const-wide/16 v6, 0x0

    iput-wide v6, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->nextRewards:J

    iput-wide v6, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->nextCrateRead:J

    .line 325
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->rewardPositions:Ljava/util/Map;

    .line 326
    iput-wide v6, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->nextBlueVentRead:J

    iput-wide v6, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->nextEco:J

    .line 328
    :cond_9
    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->state:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;

    invoke-virtual {v0, v11}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->readOrbs(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;

    move-result-object v13

    .line 329
    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->last:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    .line 330
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v7

    .line 331
    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->actorIds:[I

    array-length v0, v0

    const-wide/32 v14, 0x5f5e100

    if-lez v0, :cond_d

    if-eqz v13, :cond_d

    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->actorScene:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;

    if-ne v0, v10, :cond_a

    iget-wide v3, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->nextActors:J
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_5

    cmp-long v0, v7, v3

    if-ltz v0, :cond_d

    .line 333
    :cond_a
    :try_start_1
    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->state:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;

    iget-object v3, v10, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->actorIds:[I

    invoke-virtual {v0, v11, v13, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->readActors(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;[I)Ljava/util/List;

    move-result-object v0

    .line 334
    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->actors:Ljava/util/List;

    invoke-static {v3, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->sameActors(Ljava/util/List;Ljava/util/List;)Z

    move-result v3

    if-nez v3, :cond_b

    iput-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->actors:Ljava/util/List;
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 337
    :cond_b
    goto :goto_3

    .line 335
    :catch_0
    move-exception v0

    .line 336
    :try_start_2
    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->actorScene:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;

    if-eq v0, v10, :cond_c

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->actors:Ljava/util/List;

    .line 338
    :cond_c
    :goto_3
    iput-object v10, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->actorScene:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;

    .line 339
    add-long v3, v7, v14

    iput-wide v3, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->nextActors:J

    goto :goto_4

    .line 340
    :cond_d
    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->actorIds:[I

    array-length v0, v0

    if-eqz v0, :cond_e

    if-nez v13, :cond_f

    .line 341
    :cond_e
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->actors:Ljava/util/List;

    .line 343
    :cond_f
    :goto_4
    iget v0, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->filters:I

    and-int/lit16 v0, v0, 0x3c0

    const-wide/32 v3, 0x7735940

    if-eqz v0, :cond_11

    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->ecoIds:[I

    array-length v0, v0

    if-lez v0, :cond_11

    iget-wide v14, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->nextEco:J

    cmp-long v0, v7, v14

    if-ltz v0, :cond_11

    .line 344
    add-long v14, v7, v3

    iput-wide v14, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->nextEco:J
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_5

    .line 346
    :try_start_3
    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->state:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;

    iget-object v9, v10, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->ecoIds:[I

    invoke-virtual {v0, v13, v9}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->readInactiveEco(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;[I)Ljava/util/Set;

    move-result-object v0

    .line 347
    iget-object v9, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->inactiveEco:Ljava/util/Set;

    invoke-interface {v0, v9}, Ljava/util/Set;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_10

    iput-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->inactiveEco:Ljava/util/Set;
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1

    .line 350
    :cond_10
    goto :goto_5

    .line 348
    :catch_1
    move-exception v0

    .line 352
    :cond_11
    :goto_5
    if-eqz v5, :cond_13

    :try_start_4
    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->blueVentIds:[I

    array-length v0, v0

    if-lez v0, :cond_13

    iget-wide v14, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->nextBlueVentRead:J

    cmp-long v0, v7, v14

    if-ltz v0, :cond_13

    .line 353
    add-long/2addr v3, v7

    iput-wide v3, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->nextBlueVentRead:J
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_5

    .line 355
    :try_start_5
    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->state:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;

    iget-object v3, v10, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->blueVentIds:[I

    invoke-virtual {v0, v11, v13, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->readBlueVentStates(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;[I)Ljava/util/Map;

    move-result-object v0

    .line 356
    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->blueVentStates:Ljava/util/Map;

    invoke-interface {v0, v3}, Ljava/util/Map;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_12

    iput-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->blueVentStates:Ljava/util/Map;
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_2

    .line 359
    :cond_12
    goto :goto_6

    .line 357
    :catch_2
    move-exception v0

    .line 361
    :cond_13
    :goto_6
    if-eqz v13, :cond_15

    :try_start_6
    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->crates:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_15

    iget-wide v3, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->nextCrateRead:J

    cmp-long v0, v7, v3

    if-ltz v0, :cond_15

    .line 362
    const-wide/32 v3, 0x5f5e100

    add-long v14, v7, v3

    iput-wide v14, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->nextCrateRead:J
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_5

    .line 364
    :try_start_7
    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->state:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;

    iget-object v3, v10, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->crates:Ljava/util/List;

    invoke-virtual {v0, v11, v13, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->readBrokenNearbyCrates(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;Ljava/util/List;)Ljava/util/Set;

    move-result-object v0

    .line 365
    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->brokenCrates:Ljava/util/Set;

    invoke-interface {v0, v3}, Ljava/util/Set;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_14

    iput-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->brokenCrates:Ljava/util/Set;
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_3

    .line 368
    :cond_14
    goto :goto_7

    .line 366
    :catch_3
    move-exception v0

    .line 370
    :cond_15
    :goto_7
    :try_start_8
    iget v0, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->filters:I

    and-int/lit16 v0, v0, 0x1000

    if-eqz v0, :cond_17

    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->rewardActors:[[I

    array-length v0, v0

    if-lez v0, :cond_17

    iget-wide v3, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->nextRewards:J

    cmp-long v0, v7, v3

    if-ltz v0, :cond_17

    .line 371
    const-wide/32 v3, 0xee6b280

    add-long/2addr v7, v3

    iput-wide v7, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->nextRewards:J
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_5

    .line 373
    :try_start_9
    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->state:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;

    iget-object v3, v10, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->rewardActors:[[I

    invoke-virtual {v0, v11, v13, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->readRewardPositions(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;[[I)Ljava/util/Map;

    move-result-object v0

    .line 374
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_16

    .line 375
    new-instance v3, Ljava/util/LinkedHashMap;

    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->rewardPositions:Ljava/util/Map;

    invoke-direct {v3, v4}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    .line 376
    invoke-interface {v3, v0}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 377
    new-instance v0, Ljava/util/ArrayList;

    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->rewardPositions:Ljava/util/Map;

    invoke-interface {v4}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance v4, Ljava/util/ArrayList;

    invoke-interface {v3}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->sameActors(Ljava/util/List;Ljava/util/List;)Z

    move-result v0

    if-nez v0, :cond_16

    .line 378
    iput-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->rewardPositions:Ljava/util/Map;
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_4

    .line 382
    :cond_16
    goto :goto_8

    .line 380
    :catch_4
    move-exception v0

    .line 384
    :cond_17
    :goto_8
    if-eqz v6, :cond_1c

    :try_start_a
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;

    if-ne v0, v10, :cond_1c

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->x:F

    iget v3, v11, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->x:F

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->near(FF)Z

    move-result v0

    if-eqz v0, :cond_1c

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->y:F

    iget v3, v11, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->y:F

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->near(FF)Z

    move-result v0

    if-eqz v0, :cond_1c

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->z:F

    iget v3, v11, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->z:F

    .line 385
    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->near(FF)Z

    move-result v0

    if-eqz v0, :cond_1c

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->cameraYaw:F

    iget v3, v11, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->cameraYaw:F

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->sameHeading(FF)Z

    move-result v0

    if-eqz v0, :cond_1c

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->facingYaw:F

    iget v3, v11, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->facingYaw:F

    .line 386
    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->sameHeading(FF)Z

    move-result v0

    if-eqz v0, :cond_1c

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->claimed:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;

    if-ne v0, v13, :cond_1c

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->actors:Ljava/util/List;

    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->actors:Ljava/util/List;

    if-ne v0, v3, :cond_1c

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->inactiveEco:Ljava/util/Set;

    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->inactiveEco:Ljava/util/Set;

    if-ne v0, v3, :cond_1c

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->blueVentStates:Ljava/util/Map;

    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->blueVentStates:Ljava/util/Map;

    if-ne v0, v3, :cond_1c

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->brokenCrates:Ljava/util/Set;

    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->brokenCrates:Ljava/util/Set;

    if-ne v0, v3, :cond_1c

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->rewardPositions:Ljava/util/Map;

    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->rewardPositions:Ljava/util/Map;

    if-ne v0, v3, :cond_1c

    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->blueVentIds:[I

    array-length v0, v0

    if-eqz v0, :cond_18

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    .line 390
    const/4 v3, 0x2

    invoke-virtual {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->cell(I)I

    move-result v0

    invoke-virtual {v11, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->cell(I)I

    move-result v3

    if-ne v0, v3, :cond_1c

    :cond_18
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->light:I

    iget v3, v11, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->light:I

    if-ne v0, v3, :cond_1c

    iget-object v0, v11, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->pose:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Pose;

    if-nez v0, :cond_19

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->pose:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Pose;

    if-nez v0, :cond_1c

    goto :goto_9

    :cond_19
    iget-object v0, v11, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->pose:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Pose;

    iget-object v3, v6, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->pose:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Pose;

    .line 392
    invoke-virtual {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Pose;->same(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Pose;)Z

    move-result v0

    if-eqz v0, :cond_1c

    :goto_9
    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->particleTicks:I

    div-int/lit8 v0, v0, 0xa

    iget v3, v11, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->particleTicks:I

    div-int/lit8 v3, v3, 0xa

    if-ne v0, v3, :cond_1c

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget v3, v10, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->regionIndex:I

    .line 394
    invoke-virtual {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->orbCount(I)I

    move-result v0

    iget v3, v10, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->regionIndex:I

    invoke-virtual {v11, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->orbCount(I)I

    move-result v3

    if-ne v0, v3, :cond_1c

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget-object v3, v10, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->region:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Region;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Region;->flyTask:I

    .line 395
    invoke-virtual {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->flies(I)I

    move-result v0

    iget-object v3, v10, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->region:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Region;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Region;->flyTask:I

    invoke-virtual {v11, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->flies(I)I

    move-result v3

    if-ne v0, v3, :cond_1c

    .line 396
    nop

    .line 397
    iget-object v0, v10, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->region:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Region;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Region;->cells:[I

    array-length v3, v0

    const/4 v4, 0x0

    const/4 v5, 0x1

    :goto_a
    if-ge v4, v3, :cond_1b

    aget v7, v0, v4

    .line 398
    iget-object v8, v6, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    invoke-virtual {v8, v7}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->cell(I)I

    move-result v8

    invoke-virtual {v11, v7}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->cell(I)I

    move-result v7

    if-eq v8, v7, :cond_1a

    const/4 v5, 0x0

    .line 397
    :cond_1a
    add-int/lit8 v4, v4, 0x1

    goto :goto_a

    .line 399
    :cond_1b
    if-eqz v5, :cond_1c

    return-void

    .line 401
    :cond_1c
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    iget-object v12, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->bitmap:Landroid/graphics/Bitmap;

    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->atlas:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;

    iget-object v14, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->sprites:[Landroid/graphics/Bitmap;

    iget-object v15, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->actors:Ljava/util/List;

    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->inactiveEco:Ljava/util/Set;

    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->atlas:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->ventSprites:[Landroid/graphics/Bitmap;

    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->blueVentStates:Ljava/util/Map;

    .line 403
    iget-boolean v6, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dotPlayerMarker:Z

    if-eqz v6, :cond_1d

    const/4 v6, 0x0

    :goto_b
    move-object/from16 v19, v6

    goto :goto_c

    :cond_1d
    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->atlas:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;

    iget-object v7, v11, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->pose:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Pose;

    invoke-virtual {v6, v7}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->animation(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Pose;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Animation;

    move-result-object v6

    goto :goto_b

    :goto_c
    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->brokenCrates:Ljava/util/Set;

    move-object v9, v0

    move-object/from16 v16, v3

    move-object/from16 v17, v4

    move-object/from16 v18, v5

    move-object/from16 v20, v6

    invoke-direct/range {v9 .. v20}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;-><init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;Landroid/graphics/Bitmap;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;[Landroid/graphics/Bitmap;Ljava/util/List;Ljava/util/Set;[Landroid/graphics/Bitmap;Ljava/util/Map;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Animation;Ljava/util/Set;)V

    .line 404
    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->rewardPositions:Ljava/util/Map;

    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->rewardPositions:Ljava/util/Map;

    .line 405
    iput-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->last:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    .line 406
    iput-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->pending:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    .line 407
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->posted:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-virtual {v0, v3, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_1e

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$$ExternalSyntheticLambda7;

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$$ExternalSyntheticLambda7;-><init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)V

    invoke-virtual {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->post(Ljava/lang/Runnable;)Z
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_5

    .line 411
    :cond_1e
    goto :goto_e

    .line 317
    :cond_1f
    :goto_d
    return-void

    .line 408
    :catch_5
    move-exception v0

    .line 409
    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->state:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->reset()V

    .line 412
    :goto_e
    return-void

    .line 306
    :cond_20
    :goto_f
    return-void
.end method

.method private pollAtFrameRate(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;)V
    .locals 5

    .line 293
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;

    if-eq p1, v0, :cond_0

    return-void

    .line 294
    :cond_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    .line 295
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->poll(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;)V

    .line 296
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;

    if-eq p1, v2, :cond_1

    return-void

    .line 297
    :cond_1
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    sub-long/2addr v2, v0

    const-wide/32 v0, 0xfe502b

    sub-long/2addr v0, v2

    const-wide/32 v2, 0xf4240

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    .line 299
    :try_start_0
    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$$ExternalSyntheticLambda21;

    invoke-direct {v3, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$$ExternalSyntheticLambda21;-><init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;)V

    sget-object v4, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v2, v3, v0, v1, v4}, Ljava/util/concurrent/ScheduledExecutorService;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;
    :try_end_0
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    .line 302
    goto :goto_0

    .line 300
    :catch_0
    move-exception v0

    .line 301
    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {p1}, Ljava/util/concurrent/ScheduledExecutorService;->isShutdown()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 303
    :goto_0
    return-void

    .line 301
    :cond_2
    throw v0
.end method

.method private present()V
    .locals 13

    .line 436
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->posted:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 437
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->pending:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    .line 438
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;

    .line 439
    if-eqz v2, :cond_12

    if-nez v0, :cond_0

    goto/16 :goto_9

    .line 440
    :cond_0
    iget-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->worldReady:Z

    const/4 v4, 0x1

    if-nez v3, :cond_1

    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->atlas:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;

    if-eqz v3, :cond_1

    move v3, v4

    goto :goto_0

    :cond_1
    move v3, v1

    .line 441
    :goto_0
    if-eqz v3, :cond_2

    .line 442
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->world:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->atlas:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->worldEntries:Ljava/util/List;

    iget-object v7, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->atlas:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;

    iget-object v7, v7, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->worldArt:Ljava/util/List;

    invoke-virtual {v5, v6, v7}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->setWorld(Ljava/util/List;Ljava/util/List;)V

    .line 443
    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->atlas:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;->worldEntries:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    xor-int/2addr v2, v4

    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->worldReady:Z

    .line 445
    :cond_2
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    if-eqz v2, :cond_4

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;

    if-eq v2, v5, :cond_3

    goto :goto_1

    :cond_3
    move v2, v1

    goto :goto_2

    :cond_4
    :goto_1
    move v2, v4

    .line 446
    :goto_2
    if-nez v2, :cond_6

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->actors:Ljava/util/List;

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->actors:Ljava/util/List;

    if-eq v5, v6, :cond_5

    goto :goto_3

    :cond_5
    move v5, v1

    goto :goto_4

    :cond_6
    :goto_3
    move v5, v4

    .line 447
    :goto_4
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v6

    .line 448
    if-nez v2, :cond_8

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->followPosition:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    if-eqz v8, :cond_8

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget v8, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->x:F

    iget-object v9, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->followPosition:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget v9, v9, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->x:F

    sub-float/2addr v8, v9

    float-to-double v8, v8

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget v10, v10, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->z:F

    iget-object v11, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->followPosition:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget v11, v11, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->z:F

    sub-float/2addr v10, v11

    float-to-double v10, v10

    .line 449
    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v8

    const-wide v10, 0x3fa47ae140000000L    # 0.03999999910593033

    cmpl-double v8, v8, v10

    if-ltz v8, :cond_7

    goto :goto_5

    :cond_7
    move v8, v1

    goto :goto_6

    :cond_8
    :goto_5
    move v8, v4

    .line 451
    :goto_6
    if-nez v8, :cond_9

    iget-wide v9, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->followPositionAt:J

    sub-long v9, v6, v9

    const-wide/32 v11, 0xee6b280

    cmp-long v9, v9, v11

    if-ltz v9, :cond_a

    .line 452
    :cond_9
    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iput-object v9, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->followPosition:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    .line 453
    iput-wide v6, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->followPositionAt:J

    .line 455
    :cond_a
    if-eqz v8, :cond_b

    iget-boolean v6, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->touchingMap:Z

    if-nez v6, :cond_b

    move v6, v4

    goto :goto_7

    :cond_b
    move v6, v1

    .line 456
    :goto_7
    const/high16 v7, 0x3f800000    # 1.0f

    if-nez v2, :cond_c

    if-eqz v6, :cond_d

    iget v8, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->zoom:F

    cmpl-float v8, v8, v7

    if-lez v8, :cond_d

    .line 457
    :cond_c
    const/4 v8, 0x0

    iput v8, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dragY:F

    iput v8, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dragX:F

    .line 458
    const/4 v8, 0x0

    iput-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->zoomAnchor:Landroid/graphics/PointF;

    .line 460
    :cond_d
    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    .line 461
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->sprites:[Landroid/graphics/Bitmap;

    iput-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->sprites:[Landroid/graphics/Bitmap;

    .line 462
    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->ventSprites:[Landroid/graphics/Bitmap;

    iput-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->ventSprites:[Landroid/graphics/Bitmap;

    .line 463
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->updateWorldPlayer()V

    .line 464
    if-eqz v3, :cond_e

    iget-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->preferWorld:Z

    if-eqz v3, :cond_e

    iget-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->worldReady:Z

    if-eqz v3, :cond_e

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->showWorldMap()V

    goto :goto_8

    .line 465
    :cond_e
    if-eqz v2, :cond_f

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->showMapStyle()V

    goto :goto_8

    .line 466
    :cond_f
    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->showingTerrain:Z

    if-eqz v2, :cond_10

    .line 467
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->terrain:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->x:F

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget v8, v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->y:F

    add-float/2addr v8, v7

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget v7, v7, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->z:F

    invoke-virtual {v2, v3, v8, v7, v6}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->followPlayer(FFFZ)V

    .line 468
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->terrain:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->cameraHeading()F

    move-result v3

    invoke-virtual {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->setGameYaw(F)V

    .line 469
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->terrain:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->light:I

    invoke-virtual {v2, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->setLight(I)V

    .line 470
    if-eqz v5, :cond_10

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->updatePracticeDummies()V

    .line 472
    :cond_10
    :goto_8
    iput-boolean v4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->detected:Z

    .line 473
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->heading:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 474
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->updateSummary()V

    .line 475
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->isWorldShown()Z

    move-result v0

    if-nez v0, :cond_11

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->map:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->invalidate()V

    .line 476
    :cond_11
    return-void

    .line 439
    :cond_12
    :goto_9
    return-void
.end method

.method private remainingRewards(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;)I
    .locals 5

    .line 826
    nop

    .line 827
    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->rewardTasks:[I

    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v1, v0, :cond_1

    aget v3, p1, v1

    .line 828
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    invoke-virtual {v4, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->cell(I)I

    move-result v3

    .line 829
    if-gez v3, :cond_0

    const/4 p1, -0x1

    return p1

    .line 830
    :cond_0
    rsub-int/lit8 v3, v3, 0x1

    add-int/2addr v2, v3

    .line 827
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 832
    :cond_1
    return v2
.end method

.method private static sameActors(Ljava/util/List;Ljava/util/List;)Z
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;",
            ">;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;",
            ">;)Z"
        }
    .end annotation

    .line 415
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    return v2

    .line 416
    :cond_0
    move v0, v2

    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_3

    .line 417
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;

    .line 418
    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;->id:I

    iget v5, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;->id:I

    if-ne v4, v5, :cond_2

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;->x:F

    iget v5, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;->x:F

    invoke-static {v4, v5}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->near(FF)Z

    move-result v4

    if-eqz v4, :cond_2

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;->y:F

    iget v5, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;->y:F

    invoke-static {v4, v5}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->near(FF)Z

    move-result v4

    if-eqz v4, :cond_2

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;->z:F

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;->z:F

    invoke-static {v1, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->near(FF)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_1

    .line 416
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 418
    :cond_2
    :goto_1
    return v2

    .line 420
    :cond_3
    const/4 p0, 0x1

    return p0
.end method

.method private static sameHeading(FF)Z
    .locals 2

    .line 428
    invoke-static {p0, p1}, Ljava/lang/Float;->compare(FF)I

    move-result v0

    if-eqz v0, :cond_1

    sub-float/2addr p0, p1

    float-to-double p0, p0

    const-wide v0, 0x4076800000000000L    # 360.0

    invoke-static {p0, p1, v0, v1}, Ljava/lang/Math;->IEEEremainder(DD)D

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Math;->abs(D)D

    move-result-wide p0

    const-wide/high16 v0, 0x3fd0000000000000L    # 0.25

    cmpg-double p0, p0, v0

    if-gez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private saveZoom()V
    .locals 4

    .line 602
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->showingTerrain:Z

    if-eqz v0, :cond_0

    const-string v0, "terrain_zoom"

    goto :goto_0

    :cond_0
    const-string v0, "top_down_zoom"

    .line 603
    :goto_0
    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->showingTerrain:Z

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->terrain:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->zoom()F

    move-result v1

    goto :goto_1

    :cond_1
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->zoom:F

    .line 604
    :goto_1
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->preferences:Landroid/content/SharedPreferences;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-interface {v2, v0, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v2

    cmpl-float v2, v2, v1

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->preferences:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2, v0, v1}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 605
    :cond_2
    return-void
.end method

.method private savedZoom(Ljava/lang/String;F)F
    .locals 2

    .line 597
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->preferences:Landroid/content/SharedPreferences;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result p1

    .line 598
    invoke-static {p1}, Ljava/lang/Float;->isFinite(F)Z

    move-result v0

    if-eqz v0, :cond_0

    const/high16 v0, 0x41400000    # 12.0f

    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {p2, p1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    :cond_0
    return v1
.end method

.method private showCollected()Z
    .locals 1

    .line 849
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->filters:I

    and-int/lit8 v0, v0, 0x20

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private showHudPart(I)Z
    .locals 2

    .line 674
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->hudParts:I

    const/4 v1, 0x1

    shl-int p1, v1, p1

    and-int/2addr p1, v0

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method private showLiveMap()V
    .locals 3

    .line 500
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->preferWorld:Z

    .line 501
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->preferences:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "world_map"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 502
    const/4 v1, 0x0

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dragY:F

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dragX:F

    .line 503
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->zoomAnchor:Landroid/graphics/PointF;

    .line 504
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->world:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->setVisibility(I)V

    .line 505
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->map:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    invoke-virtual {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->setVisibility(I)V

    .line 506
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->showMapStyle()V

    .line 507
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->updateSummary()V

    .line 508
    return-void
.end method

.method private showMapStyle()V
    .locals 6

    .line 544
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->canSwitchMap()Z

    move-result v0

    .line 545
    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->preferTerrain:Z

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->isWorldShown()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v1

    .line 546
    :goto_0
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->updateMapControls()V

    .line 547
    if-eqz v0, :cond_3

    .line 548
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->terrain:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    if-nez v2, :cond_1

    .line 549
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->map:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$$ExternalSyntheticLambda2;

    invoke-direct {v5, v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$$ExternalSyntheticLambda2;-><init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;)V

    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$$ExternalSyntheticLambda3;

    invoke-direct {v4, p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$$ExternalSyntheticLambda3;-><init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)V

    invoke-direct {v2, v3, v5, v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;-><init>(Landroid/content/Context;Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    iput-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->terrain:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    .line 554
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->terrain:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    const-string v3, "terrain_zoom"

    const v4, 0x3ef1826b

    invoke-direct {p0, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->savedZoom(Ljava/lang/String;F)F

    move-result v3

    invoke-virtual {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->resetCamera(F)V

    .line 555
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->terrain:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v2, v1, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 557
    :cond_1
    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->showingTerrain:Z

    if-nez v2, :cond_2

    .line 558
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->terrain:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    invoke-virtual {v2, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->setVisibility(I)V

    .line 559
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->terrain:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->onResume()V

    .line 561
    :cond_2
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->terrain:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->cameraHeading()F

    move-result v2

    invoke-virtual {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->setGameYaw(F)V

    .line 562
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->terrain:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->terrain:Ljava/lang/String;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->oceanColor:I

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->transitionRoutes:[Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;

    invoke-virtual {v1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->showScene(Ljava/lang/String;I[Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;)V

    .line 563
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->terrain:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->light:I

    invoke-virtual {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->setLight(I)V

    .line 564
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->terrain:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->lamps:[F

    invoke-virtual {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->setLamps([F)V

    .line 565
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->terrain:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->clearForeground:Z

    invoke-virtual {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->setClearForeground(Z)V

    .line 566
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->updatePracticeDummies()V

    .line 567
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->terrain:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->x:F

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->y:F

    const/high16 v4, 0x3f800000    # 1.0f

    add-float/2addr v3, v4

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->z:F

    invoke-virtual {v1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->followPlayer(FFF)V

    goto :goto_1

    .line 568
    :cond_3
    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->showingTerrain:Z

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->terrain:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    if-eqz v1, :cond_4

    .line 569
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->terrain:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->setVisibility(I)V

    .line 570
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->terrain:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->onPause()V

    .line 572
    :cond_4
    :goto_1
    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->showingTerrain:Z

    .line 573
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->map:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->invalidate()V

    .line 574
    return-void
.end method

.method private showPlayerMarkerSettings()V
    .locals 4

    .line 698
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 699
    const-string v1, "Player marker style"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Dot"

    const-string v2, "Jak"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    .line 700
    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dotPlayerMarker:Z

    xor-int/lit8 v2, v2, 0x1

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$$ExternalSyntheticLambda17;

    invoke-direct {v3, p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$$ExternalSyntheticLambda17;-><init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)V

    invoke-virtual {v0, v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 706
    const-string v1, "Cancel"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 707
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 708
    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/PopupTheme;->show(Landroid/app/Dialog;)V

    .line 709
    return-void
.end method

.method private showPlayerMarkerSize(Landroid/widget/TextView;)V
    .locals 4

    .line 659
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 660
    const-string v1, "Player icon size"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "2\u00d7"

    const-string v2, "3\u00d7"

    const-string v3, "1\u00d7"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->playerMarkerSize:I

    add-int/lit8 v2, v2, -0x1

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$$ExternalSyntheticLambda4;

    invoke-direct {v3, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$$ExternalSyntheticLambda4;-><init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;Landroid/widget/TextView;)V

    .line 661
    invoke-virtual {v0, v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 668
    const-string v0, "Cancel"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 669
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 670
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/PopupTheme;->show(Landroid/app/Dialog;)V

    .line 671
    return-void
.end method

.method private showPoint(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;)V
    .locals 9

    .line 857
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->getContext()Landroid/content/Context;

    move-result-object v0

    instance-of v0, v0, Landroid/app/Activity;

    if-eqz v0, :cond_10

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    if-nez v0, :cond_0

    goto/16 :goto_a

    .line 858
    :cond_0
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->manualKey(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;)Ljava/lang/String;

    move-result-object v0

    .line 859
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->status(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;)I

    move-result v1

    .line 860
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->preferences:Landroid/content/SharedPreferences;

    const/4 v3, 0x0

    invoke-interface {v2, v0, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    .line 861
    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->rewardTasks:[I

    const/4 v4, 0x0

    if-nez v3, :cond_1

    move-object v3, v4

    goto :goto_0

    :cond_1
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->rewardPositions:Ljava/util/Map;

    iget v5, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->task:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;

    .line 862
    :goto_0
    if-nez v3, :cond_2

    iget v3, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->y:F

    goto :goto_1

    :cond_2
    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;->y:F

    :goto_1
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->y:F

    sub-float/2addr v3, v5

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 863
    if-nez v3, :cond_3

    const-string v3, "At Jak\'s elevation"

    goto :goto_3

    .line 864
    :cond_3
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " m "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    if-lez v3, :cond_4

    const-string v3, "above"

    goto :goto_2

    :cond_4
    const-string v3, "below"

    :goto_2
    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " Jak"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 865
    :goto_3
    iget-object v5, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->label:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->fallbackLabel()Ljava/lang/String;

    move-result-object v5

    goto :goto_4

    :cond_5
    iget-object v5, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->label:Ljava/lang/String;

    .line 866
    :goto_4
    nop

    .line 867
    iget-object v6, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->rewardTasks:[I

    const-string v7, "\n"

    if-eqz v6, :cond_9

    .line 868
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v8, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->event:Ljava/lang/String;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, " reward\n"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 869
    iget v6, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->orbCost:I

    if-lez v6, :cond_6

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v6, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->orbCost:I

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, " Precursor Orbs per Power Cell"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 870
    :cond_6
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->remainingRewards(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;)I

    move-result v6

    .line 871
    if-ltz v6, :cond_7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, " of "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->rewardTasks:[I

    array-length p1, p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, " Power Cells remaining"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    move-object v3, p1

    goto :goto_7

    .line 872
    :cond_7
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    if-eqz v2, :cond_8

    const-string v3, "\nMarked collected"

    goto :goto_5

    :cond_8
    const-string v3, "\nCollection status unavailable"

    :goto_5
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    move-object v3, p1

    goto :goto_7

    .line 873
    :cond_9
    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->category:I

    const/4 v6, 0x6

    if-ge p1, v6, :cond_d

    .line 874
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const/4 v3, 0x1

    if-ne v1, v3, :cond_a

    const-string v3, "Collected"

    goto :goto_6

    .line 875
    :cond_a
    if-nez v1, :cond_b

    const-string v3, "Uncollected"

    goto :goto_6

    :cond_b
    if-eqz v2, :cond_c

    const-string v3, "Marked collected"

    goto :goto_6

    :cond_c
    const-string v3, "Collection status unavailable"

    :goto_6
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_8

    .line 873
    :cond_d
    :goto_7
    nop

    .line 877
    :goto_8
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {p1, v6}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 878
    invoke-virtual {p1, v5}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1, v3}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v3, "Close"

    invoke-virtual {p1, v3, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 879
    if-gez v1, :cond_f

    .line 880
    if-eqz v2, :cond_e

    const-string v1, "Unmark"

    goto :goto_9

    :cond_e
    const-string v1, "Mark collected"

    :goto_9
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$$ExternalSyntheticLambda15;

    invoke-direct {v3, p0, v0, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$$ExternalSyntheticLambda15;-><init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;Ljava/lang/String;Z)V

    invoke-virtual {p1, v1, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 885
    :cond_f
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/PopupTheme;->show(Landroid/app/Dialog;)V

    .line 886
    return-void

    .line 857
    :cond_10
    :goto_a
    return-void
.end method

.method private showWorldMap()V
    .locals 3

    .line 489
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->worldReady:Z

    if-nez v0, :cond_0

    return-void

    .line 490
    :cond_0
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->preferWorld:Z

    const/4 v1, 0x1

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->preferences:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "world_map"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 491
    :cond_1
    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->preferWorld:Z

    .line 492
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->map:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->setVisibility(I)V

    .line 493
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->world:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->setVisibility(I)V

    .line 494
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->updateWorldPlayer()V

    .line 495
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->showMapStyle()V

    .line 496
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->updateSummary()V

    .line 497
    return-void
.end method

.method private status(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;)I
    .locals 8

    .line 799
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->kind:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, -0x1

    sparse-switch v1, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v1, "orb_crate"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_1

    :sswitch_1
    const-string v1, "eco-vent"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v2

    goto :goto_1

    :sswitch_2
    const-string v1, "door"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto :goto_1

    :sswitch_3
    const-string v1, "cell"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x6

    goto :goto_1

    :sswitch_4
    const-string v1, "orb"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    goto :goto_1

    :sswitch_5
    const-string v1, "fly"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x8

    goto :goto_1

    :sswitch_6
    const-string v1, "eco"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v3

    goto :goto_1

    :sswitch_7
    const-string v1, "reward"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x7

    goto :goto_1

    :sswitch_8
    const-string v1, "orb-cache-top"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x5

    goto :goto_1

    :goto_0
    move v0, v4

    :goto_1
    packed-switch v0, :pswitch_data_0

    .line 821
    return v4

    .line 818
    :pswitch_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->task:I

    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->flies(I)I

    move-result v0

    .line 819
    if-gez v0, :cond_1

    goto :goto_2

    :cond_1
    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->bit:I

    shr-int p1, v0, p1

    and-int/lit8 v4, p1, 0x1

    :goto_2
    return v4

    .line 815
    :pswitch_1
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->remainingRewards(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;)I

    move-result p1

    .line 816
    if-gez p1, :cond_2

    move v2, v4

    goto :goto_3

    :cond_2
    if-nez p1, :cond_3

    goto :goto_3

    :cond_3
    move v2, v3

    :goto_3
    return v2

    .line 813
    :pswitch_2
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->task:I

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->cell(I)I

    move-result p1

    return p1

    .line 809
    :pswitch_3
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->claimed:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;

    if-nez v0, :cond_4

    move v0, v4

    goto :goto_4

    .line 810
    :cond_4
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->claimed:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->id:I

    iget-object v5, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->kind:Ljava/lang/String;

    iget v6, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->count:I

    iget v7, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->bit:I

    invoke-virtual {v0, v1, v5, v6, v7}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;->collected(ILjava/lang/String;II)I

    move-result v0

    .line 811
    :goto_4
    if-gez v0, :cond_5

    move v2, v4

    goto :goto_5

    :cond_5
    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->count:I

    if-ne v0, p1, :cond_6

    goto :goto_5

    :cond_6
    move v2, v3

    :goto_5
    return v2

    .line 805
    :pswitch_4
    iget-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->persistentOpen:Z

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->claimed:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->claimed:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->id:I

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;->actorComplete(I)Z

    move-result p1

    if-eqz p1, :cond_7

    goto :goto_6

    :cond_7
    move v2, v3

    :goto_6
    return v2

    .line 803
    :pswitch_5
    return v3

    .line 801
    :pswitch_6
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->inactiveEco:Ljava/util/Set;

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->id:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1

    nop

    :sswitch_data_0
    .sparse-switch
        -0x58afe4e4 -> :sswitch_8
        -0x37b0b0d1 -> :sswitch_7
        0x18791 -> :sswitch_6
        0x18c73 -> :sswitch_5
        0x1aedf -> :sswitch_4
        0x2e8962 -> :sswitch_3
        0x2f23ae -> :sswitch_2
        0x30fad971 -> :sswitch_1
        0x73d99263 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private updateMapControls()V
    .locals 5

    .line 577
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->canSwitchMap()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->showHudPart(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v1

    .line 578
    :goto_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->viewMode:Landroid/widget/TextView;

    const/16 v3, 0x8

    if-eqz v0, :cond_1

    move v4, v1

    goto :goto_1

    :cond_1
    move v4, v3

    :goto_1
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 579
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->isWorldShown()Z

    move-result v2

    if-eqz v2, :cond_2

    const-string v2, "3D Area"

    goto :goto_2

    :cond_2
    const-string v2, "Switch Map"

    .line 580
    :goto_2
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->viewMode:Landroid/widget/TextView;

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 581
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->viewMode:Landroid/widget/TextView;

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 582
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->isWorldShown()Z

    move-result v2

    if-eqz v2, :cond_3

    const-string v2, "Find Jak"

    goto :goto_3

    :cond_3
    const-string v2, "World Map"

    .line 583
    :goto_3
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->worldMode:Landroid/widget/TextView;

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 584
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->worldMode:Landroid/widget/TextView;

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 585
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->worldMode:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/FrameLayout$LayoutParams;

    .line 586
    if-eqz v0, :cond_4

    const/high16 v0, 0x42880000    # 68.0f

    goto :goto_4

    :cond_4
    const/high16 v0, 0x41000000    # 8.0f

    :goto_4
    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dp(F)I

    move-result v0

    .line 587
    iget v4, v2, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    if-eq v4, v0, :cond_5

    .line 588
    iput v0, v2, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 589
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->worldMode:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 591
    :cond_5
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->worldMode:Landroid/widget/TextView;

    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->worldReady:Z

    if-eqz v2, :cond_6

    move v2, v1

    goto :goto_5

    :cond_6
    move v2, v3

    :goto_5
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 592
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->regionPicker:Landroid/widget/TextView;

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->isWorldShown()Z

    move-result v2

    if-eqz v2, :cond_7

    move v2, v1

    goto :goto_6

    :cond_7
    move v2, v3

    :goto_6
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 593
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->worldItems:Landroid/widget/TextView;

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->isWorldShown()Z

    move-result v2

    if-eqz v2, :cond_8

    goto :goto_7

    :cond_8
    move v1, v3

    :goto_7
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 594
    return-void
.end method

.method private updatePracticeDummies()V
    .locals 11

    .line 608
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    .line 609
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->actors:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;

    .line 610
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->actorArt:Ljava/util/Map;

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;->id:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$ActorArt;

    .line 611
    if-eqz v3, :cond_0

    iget-boolean v4, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$ActorArt;->practiceDummy:Z

    if-nez v4, :cond_1

    goto :goto_0

    .line 612
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_2

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 613
    :cond_2
    new-instance v10, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Dummy;

    iget-object v5, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$ActorArt;->image:Landroid/graphics/Bitmap;

    iget v6, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;->x:F

    iget v7, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;->y:F

    iget v8, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;->z:F

    iget v9, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$ActorArt;->height:F

    move-object v4, v10

    invoke-direct/range {v4 .. v9}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Dummy;-><init>(Landroid/graphics/Bitmap;FFFF)V

    invoke-interface {v0, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 614
    goto :goto_0

    .line 615
    :cond_3
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->terrain:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->terrain:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->setPracticeDummies(Ljava/lang/String;Ljava/util/List;)V

    .line 616
    return-void
.end method

.method private updateSummary()V
    .locals 15

    .line 735
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    if-nez v0, :cond_0

    return-void

    .line 736
    :cond_0
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->isWorldShown()Z

    move-result v0

    const/16 v1, 0x8

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->world:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->id:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->showsLiveDetail(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 737
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->counts:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 738
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->regionName:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 739
    return-void

    .line 741
    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;

    .line 742
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->region:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Region;

    .line 743
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 744
    iget-boolean v4, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->collectibleFree:Z

    const/4 v5, 0x0

    if-nez v4, :cond_a

    .line 745
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->regionIndex:I

    invoke-virtual {v4, v6}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->orbCount(I)I

    move-result v4

    .line 746
    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget v7, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Region;->flyTask:I

    invoke-virtual {v6, v7}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->flies(I)I

    move-result v6

    .line 747
    nop

    .line 748
    nop

    .line 749
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->cellTasks:[I

    array-length v8, v7

    const/4 v9, 0x1

    move v10, v5

    move v11, v10

    move v12, v9

    :goto_0
    if-ge v10, v8, :cond_3

    aget v13, v7, v10

    .line 750
    iget-object v14, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    iget-object v14, v14, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    invoke-virtual {v14, v13}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->cell(I)I

    move-result v13

    .line 751
    if-gez v13, :cond_2

    move v12, v5

    goto :goto_1

    .line 752
    :cond_2
    add-int/2addr v11, v13

    .line 749
    :goto_1
    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    .line 754
    :cond_3
    invoke-direct {p0, v5}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->showHudPart(I)Z

    move-result v7

    if-eqz v7, :cond_6

    .line 755
    iget-boolean v7, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->wholeRegion:Z

    if-eqz v7, :cond_4

    .line 756
    sget-object v7, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->FILTERS:[Ljava/lang/String;

    aget-object v7, v7, v5

    iget v8, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Region;->orbs:I

    invoke-static {v3, v7, v8, v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->line(Ljava/lang/StringBuilder;Ljava/lang/String;II)V

    goto :goto_3

    .line 758
    :cond_4
    iget v7, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Region;->orbs:I

    if-ne v4, v7, :cond_5

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->orbTotal:I

    goto :goto_2

    :cond_5
    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->localOrbs(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;)I

    move-result v4

    .line 759
    :goto_2
    sget-object v7, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->FILTERS:[Ljava/lang/String;

    aget-object v7, v7, v5

    iget v8, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->orbTotal:I

    invoke-static {v3, v7, v8, v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->line(Ljava/lang/StringBuilder;Ljava/lang/String;II)V

    .line 762
    :cond_6
    :goto_3
    invoke-direct {p0, v9}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->showHudPart(I)Z

    move-result v4

    const/4 v7, -0x1

    if-eqz v4, :cond_8

    sget-object v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->FILTERS:[Ljava/lang/String;

    aget-object v4, v4, v9

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->cellTasks:[I

    array-length v8, v8

    if-eqz v12, :cond_7

    goto :goto_4

    :cond_7
    move v11, v7

    :goto_4
    invoke-static {v3, v4, v8, v11}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->line(Ljava/lang/StringBuilder;Ljava/lang/String;II)V

    .line 763
    :cond_8
    const/4 v4, 0x2

    invoke-direct {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->showHudPart(I)Z

    move-result v8

    if-eqz v8, :cond_a

    sget-object v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->FILTERS:[Ljava/lang/String;

    aget-object v4, v8, v4

    iget v8, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->flyMask:I

    invoke-static {v8}, Ljava/lang/Integer;->bitCount(I)I

    move-result v8

    .line 764
    if-ltz v6, :cond_9

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->flyMask:I

    and-int/2addr v0, v6

    invoke-static {v0}, Ljava/lang/Integer;->bitCount(I)I

    move-result v7

    .line 763
    :cond_9
    invoke-static {v3, v4, v8, v7}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->line(Ljava/lang/StringBuilder;Ljava/lang/String;II)V

    .line 766
    :cond_a
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 767
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->previousSummary:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_b

    .line 768
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->counts:Landroid/widget/TextView;

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 769
    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->previousSummary:Ljava/lang/String;

    .line 771
    :cond_b
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->counts:Landroid/widget/TextView;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_c

    move v0, v1

    goto :goto_5

    :cond_c
    move v0, v5

    :goto_5
    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 772
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->regionName:Landroid/widget/TextView;

    const/4 v3, 0x3

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->showHudPart(I)Z

    move-result v3

    if-eqz v3, :cond_d

    move v1, v5

    :cond_d
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 773
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->previousTitle:Ljava/lang/String;

    iget-object v1, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Region;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e

    .line 774
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->regionName:Landroid/widget/TextView;

    iget-object v1, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Region;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 775
    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Region;->name:Ljava/lang/String;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->previousTitle:Ljava/lang/String;

    .line 777
    :cond_e
    return-void
.end method

.method private updateWorldPlayer()V
    .locals 4

    .line 483
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->isWorldShown()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    if-nez v0, :cond_0

    goto :goto_0

    .line 484
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->world:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    const/4 v1, 0x5

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->showHudPart(I)Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->setPlayerMarkerVisible(Z)V

    .line 485
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->world:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->id:Ljava/lang/String;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->x:F

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->frame:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->z:F

    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->setPlayer(Ljava/lang/String;FF)V

    .line 486
    return-void

    .line 483
    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public addMapSettings(Landroid/widget/LinearLayout;)V
    .locals 7

    .line 619
    new-instance v0, Landroid/widget/Switch;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    .line 620
    const-string v1, "Turn with camera"

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setText(Ljava/lang/CharSequence;)V

    .line 621
    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setTextColor(I)V

    .line 622
    const/high16 v2, 0x41800000    # 16.0f

    invoke-virtual {v0, v2}, Landroid/widget/Switch;->setTextSize(F)V

    .line 623
    const/high16 v3, 0x41000000    # 8.0f

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dp(F)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dp(F)I

    move-result v5

    const/4 v6, 0x0

    invoke-virtual {v0, v6, v4, v6, v5}, Landroid/widget/Switch;->setPadding(IIII)V

    .line 624
    iget-boolean v4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->turnWithCamera:Z

    invoke-virtual {v0, v4}, Landroid/widget/Switch;->setChecked(Z)V

    .line 625
    const/4 v4, 0x3

    invoke-virtual {p1, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    .line 626
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$$ExternalSyntheticLambda18;

    invoke-direct {v4, p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$$ExternalSyntheticLambda18;-><init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)V

    invoke-virtual {v0, v4}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 632
    new-instance v0, Landroid/widget/Switch;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v0, v4}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    .line 633
    const-string v4, "Clear foreground when zoomed"

    invoke-virtual {v0, v4}, Landroid/widget/Switch;->setText(Ljava/lang/CharSequence;)V

    .line 634
    invoke-virtual {v0, v1}, Landroid/widget/Switch;->setTextColor(I)V

    .line 635
    invoke-virtual {v0, v2}, Landroid/widget/Switch;->setTextSize(F)V

    .line 636
    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dp(F)I

    move-result v4

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dp(F)I

    move-result v5

    invoke-virtual {v0, v6, v4, v6, v5}, Landroid/widget/Switch;->setPadding(IIII)V

    .line 637
    iget-boolean v4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->clearForeground:Z

    invoke-virtual {v0, v4}, Landroid/widget/Switch;->setChecked(Z)V

    .line 638
    const/4 v4, 0x4

    invoke-virtual {p1, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    .line 639
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$$ExternalSyntheticLambda19;

    invoke-direct {v4, p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$$ExternalSyntheticLambda19;-><init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)V

    invoke-virtual {v0, v4}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 645
    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v0, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 646
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->playerMarkerSizeText()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 647
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 648
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 649
    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dp(F)I

    move-result v1

    const/high16 v2, 0x41400000    # 12.0f

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dp(F)I

    move-result v4

    invoke-direct {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dp(F)I

    move-result v2

    invoke-virtual {v0, v1, v4, v3, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 650
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$$ExternalSyntheticLambda20;

    invoke-direct {v1, p0, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$$ExternalSyntheticLambda20;-><init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;Landroid/widget/TextView;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 651
    const/4 v1, 0x5

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    .line 652
    return-void
.end method

.method public canSwitchMap()Z
    .locals 2

    .line 525
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->shown:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->terrain:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 526
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "activity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 527
    invoke-virtual {v0}, Landroid/app/ActivityManager;->getDeviceConfigurationInfo()Landroid/content/pm/ConfigurationInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/ConfigurationInfo;->reqGlEsVersion:I

    const/high16 v1, 0x30000

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 525
    :goto_0
    return v0
.end method

.method public hasDetectedGame()Z
    .locals 1

    .line 259
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->detected:Z

    return v0
.end method

.method synthetic lambda$addMapSettings$10$com-chimeragaming-pixelnavigator-games-jak-PrecursorTrackingView(Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 627
    iput-boolean p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->turnWithCamera:Z

    .line 628
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->preferences:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "turn_with_camera"

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 629
    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->showingTerrain:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->terrain:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->cameraHeading()F

    move-result p2

    invoke-virtual {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->setGameYaw(F)V

    .line 630
    :cond_0
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->map:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->invalidate()V

    .line 631
    return-void
.end method

.method synthetic lambda$addMapSettings$11$com-chimeragaming-pixelnavigator-games-jak-PrecursorTrackingView(Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 640
    iput-boolean p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->clearForeground:Z

    .line 641
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->preferences:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "clear_foreground"

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 642
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->terrain:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->terrain:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    invoke-virtual {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->setClearForeground(Z)V

    .line 643
    :cond_0
    return-void
.end method

.method synthetic lambda$addMapSettings$12$com-chimeragaming-pixelnavigator-games-jak-PrecursorTrackingView(Landroid/widget/TextView;Landroid/view/View;)V
    .locals 0

    .line 650
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->showPlayerMarkerSize(Landroid/widget/TextView;)V

    return-void
.end method

.method synthetic lambda$new$0$com-chimeragaming-pixelnavigator-games-jak-PrecursorTrackingView(Landroid/view/View;)V
    .locals 0

    .line 196
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->switchMap()V

    return-void
.end method

.method synthetic lambda$new$1$com-chimeragaming-pixelnavigator-games-jak-PrecursorTrackingView(Landroid/view/View;)V
    .locals 0

    .line 209
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->isWorldShown()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->world:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->findPlayer()V

    goto :goto_0

    .line 210
    :cond_0
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->showWorldMap()V

    .line 211
    :goto_0
    return-void
.end method

.method synthetic lambda$new$2$com-chimeragaming-pixelnavigator-games-jak-PrecursorTrackingView(Landroid/view/View;)V
    .locals 0

    .line 222
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->pickWorldRegion()V

    return-void
.end method

.method synthetic lambda$new$3$com-chimeragaming-pixelnavigator-games-jak-PrecursorTrackingView(Landroid/view/View;)V
    .locals 0

    .line 233
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->showMapItems()V

    return-void
.end method

.method synthetic lambda$onAttachedToWindow$4$com-chimeragaming-pixelnavigator-games-jak-PrecursorTrackingView(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;)V
    .locals 3

    .line 268
    :try_start_0
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;-><init>(Landroid/content/Context;)V

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->atlas:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Atlas;

    .line 269
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;-><init>()V

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->memory:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;

    .line 270
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->memory:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$$ExternalSyntheticLambda1;

    invoke-direct {v2, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$$ExternalSyntheticLambda1;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;)V

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;-><init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Memory;)V

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->state:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;

    .line 271
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->pollAtFrameRate(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 274
    goto :goto_0

    .line 272
    :catch_0
    move-exception p1

    .line 273
    const-string v0, "PrecursorMap"

    const-string v1, "Could not start companion"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 275
    :goto_0
    return-void
.end method

.method synthetic lambda$pickWorldRegion$8$com-chimeragaming-pixelnavigator-games-jak-PrecursorTrackingView(Ljava/util/List;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 519
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->world:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;->id:Ljava/lang/String;

    invoke-virtual {p2, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->focusScene(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$pollAtFrameRate$6$com-chimeragaming-pixelnavigator-games-jak-PrecursorTrackingView(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;)V
    .locals 0

    .line 299
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->pollAtFrameRate(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;)V

    return-void
.end method

.method synthetic lambda$showHudSettings$14$com-chimeragaming-pixelnavigator-games-jak-PrecursorTrackingView(Landroid/content/DialogInterface;IZ)V
    .locals 0

    .line 683
    const/4 p1, 0x1

    shl-int/2addr p1, p2

    .line 684
    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->hudParts:I

    if-eqz p3, :cond_0

    or-int/2addr p1, p2

    goto :goto_0

    :cond_0
    not-int p1, p1

    and-int/2addr p1, p2

    :goto_0
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->hudParts:I

    .line 685
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->preferences:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "hud_parts"

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->hudParts:I

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 686
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->updateMapControls()V

    .line 687
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->updateWorldPlayer()V

    .line 688
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->updateSummary()V

    .line 689
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->map:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->invalidate()V

    .line 690
    return-void
.end method

.method synthetic lambda$showHudSettings$15$com-chimeragaming-pixelnavigator-games-jak-PrecursorTrackingView(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 691
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->showPlayerMarkerSettings()V

    return-void
.end method

.method synthetic lambda$showMapItems$17$com-chimeragaming-pixelnavigator-games-jak-PrecursorTrackingView(Landroid/content/DialogInterface;IZ)V
    .locals 2

    .line 718
    const/4 p1, 0x1

    shl-int p2, p1, p2

    .line 719
    if-eqz p3, :cond_0

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->filters:I

    or-int/2addr p2, p3

    goto :goto_0

    :cond_0
    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->filters:I

    not-int p2, p2

    and-int/2addr p2, p3

    :goto_0
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->filters:I

    .line 720
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->preferences:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->filters:I

    and-int/lit8 p3, p3, 0x7

    const-string v0, "categories"

    invoke-interface {p2, v0, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->filters:I

    and-int/lit8 p3, p3, 0x18

    .line 721
    const-string v0, "actor_categories"

    invoke-interface {p2, v0, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->filters:I

    and-int/lit16 p3, p3, 0x3c0

    .line 722
    const-string v0, "eco_categories"

    invoke-interface {p2, v0, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->filters:I

    and-int/lit16 p3, p3, 0xc00

    .line 723
    const-string v0, "location_categories"

    invoke-interface {p2, v0, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->filters:I

    and-int/lit16 p3, p3, 0x1000

    const/4 v0, 0x0

    if-eqz p3, :cond_1

    move p3, p1

    goto :goto_1

    :cond_1
    move p3, v0

    .line 724
    :goto_1
    const-string v1, "reward_events"

    invoke-interface {p2, v1, p3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->filters:I

    and-int/lit8 p3, p3, 0x20

    if-eqz p3, :cond_2

    goto :goto_2

    :cond_2
    move p1, v0

    .line 725
    :goto_2
    const-string p3, "show_collected"

    invoke-interface {p2, p3, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 726
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->map:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->invalidate()V

    .line 727
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->world:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;->invalidate()V

    .line 728
    return-void
.end method

.method synthetic lambda$showMapStyle$9$com-chimeragaming-pixelnavigator-games-jak-PrecursorTrackingView()V
    .locals 3

    .line 550
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->preferTerrain:Z

    .line 551
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->preferences:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "terrain"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 552
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->showMapStyle()V

    .line 553
    return-void
.end method

.method synthetic lambda$showPlayerMarkerSettings$16$com-chimeragaming-pixelnavigator-games-jak-PrecursorTrackingView(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 701
    if-nez p2, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    iput-boolean p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dotPlayerMarker:Z

    .line 702
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->preferences:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string v0, "player_marker_dot"

    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->dotPlayerMarker:Z

    invoke-interface {p2, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 703
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->map:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->invalidate()V

    .line 704
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 705
    return-void
.end method

.method synthetic lambda$showPlayerMarkerSize$13$com-chimeragaming-pixelnavigator-games-jak-PrecursorTrackingView(Landroid/widget/TextView;Landroid/content/DialogInterface;I)V
    .locals 2

    .line 662
    add-int/lit8 p3, p3, 0x1

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->playerMarkerSize:I

    .line 663
    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->preferences:Landroid/content/SharedPreferences;

    invoke-interface {p3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    const-string v0, "player_marker_size"

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->playerMarkerSize:I

    invoke-interface {p3, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    invoke-interface {p3}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 664
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->playerMarkerSizeText()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 665
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->map:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->invalidate()V

    .line 666
    invoke-interface {p2}, Landroid/content/DialogInterface;->dismiss()V

    .line 667
    return-void
.end method

.method synthetic lambda$showPoint$18$com-chimeragaming-pixelnavigator-games-jak-PrecursorTrackingView(Ljava/lang/String;ZLandroid/content/DialogInterface;I)V
    .locals 0

    .line 881
    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->preferences:Landroid/content/SharedPreferences;

    invoke-interface {p3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    xor-int/lit8 p2, p2, 0x1

    invoke-interface {p3, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 882
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->map:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$MapCanvas;->invalidate()V

    .line 883
    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 3

    .line 263
    invoke-super {p0}, Landroid/widget/FrameLayout;->onAttachedToWindow()V

    .line 264
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;-><init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$1;)V

    .line 265
    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;

    .line 266
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$$ExternalSyntheticLambda14;

    invoke-direct {v2, p0, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$$ExternalSyntheticLambda14;-><init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ScheduledExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 276
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 3

    .line 279
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;

    .line 280
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;

    .line 281
    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->pending:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Update;

    .line 282
    if-eqz v0, :cond_0

    .line 283
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$$ExternalSyntheticLambda16;

    invoke-direct {v2, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$$ExternalSyntheticLambda16;-><init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ScheduledExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 286
    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ScheduledExecutorService;->shutdown()V

    .line 288
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->terrain:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->showingTerrain:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->terrain:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;->onPause()V

    .line 289
    :cond_1
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    .line 290
    return-void
.end method

.method public showHudSettings()V
    .locals 4

    .line 678
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->HUD_OPTIONS:[Ljava/lang/String;

    array-length v0, v0

    new-array v1, v0, [Z

    .line 679
    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    invoke-direct {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->showHudPart(I)Z

    move-result v3

    aput-boolean v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 680
    :cond_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 681
    const-string v2, "HUD"

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->HUD_OPTIONS:[Ljava/lang/String;

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$$ExternalSyntheticLambda8;

    invoke-direct {v3, p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$$ExternalSyntheticLambda8;-><init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)V

    .line 682
    invoke-virtual {v0, v2, v1, v3}, Landroid/app/AlertDialog$Builder;->setMultiChoiceItems([Ljava/lang/CharSequence;[ZLandroid/content/DialogInterface$OnMultiChoiceClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$$ExternalSyntheticLambda9;-><init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)V

    .line 691
    const-string v2, "Marker style"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 692
    const-string v1, "Done"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 693
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 694
    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/PopupTheme;->show(Landroid/app/Dialog;)V

    .line 695
    return-void
.end method

.method public showMapItems()V
    .locals 7

    .line 712
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->getContext()Landroid/content/Context;

    move-result-object v0

    instance-of v0, v0, Landroid/app/Activity;

    if-nez v0, :cond_0

    return-void

    .line 713
    :cond_0
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->FILTERS:[Ljava/lang/String;

    array-length v0, v0

    new-array v1, v0, [Z

    .line 714
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v0, :cond_2

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->filters:I

    const/4 v5, 0x1

    shl-int v6, v5, v3

    and-int/2addr v4, v6

    if-eqz v4, :cond_1

    goto :goto_1

    :cond_1
    move v5, v2

    :goto_1
    aput-boolean v5, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 715
    :cond_2
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 716
    const-string v2, "Map items"

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->FILTERS:[Ljava/lang/String;

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;)V

    .line 717
    invoke-virtual {v0, v2, v1, v3}, Landroid/app/AlertDialog$Builder;->setMultiChoiceItems([Ljava/lang/CharSequence;[ZLandroid/content/DialogInterface$OnMultiChoiceClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 729
    const-string v1, "Done"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 730
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 731
    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/PopupTheme;->show(Landroid/app/Dialog;)V

    .line 732
    return-void
.end method

.method public switchMap()V
    .locals 3

    .line 531
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->canSwitchMap()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 532
    :cond_0
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->isWorldShown()Z

    move-result v0

    const-string v1, "terrain"

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    .line 533
    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->preferTerrain:Z

    .line 534
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->preferences:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 535
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->showLiveMap()V

    .line 536
    return-void

    .line 538
    :cond_1
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->showingTerrain:Z

    xor-int/2addr v0, v2

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->preferTerrain:Z

    .line 539
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->preferences:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->preferTerrain:Z

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 540
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;->showMapStyle()V

    .line 541
    return-void
.end method
