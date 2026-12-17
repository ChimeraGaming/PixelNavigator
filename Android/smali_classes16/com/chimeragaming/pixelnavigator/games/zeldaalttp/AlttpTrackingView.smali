.class public final Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;
.super Landroid/view/View;
.source "AlttpTrackingView.java"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/ui/HudTelemetrySource;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;,
        Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;,
        Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;,
        Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Hit;
    }
.end annotation


# static fields
.field private static final PACKAGE:Ljava/lang/String; = "games/zelda_a_link_to_the_past_gba/maps/zelda_a_link_to_the_past_gba_maps_usa_definitive.zip"


# instance fields
.field private volatile active:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;

.field private volatile browse:Ljava/lang/String;

.field private volatile current:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;

.field private detected:Z

.field private embedded:Z

.field private volatile filter:I

.field private following:Z

.field private final gestures:Landroid/view/GestureDetector;

.field private final hits:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Hit;",
            ">;"
        }
    .end annotation
.end field

.field private itemPopupExpires:J

.field private itemPopupIcon:Landroid/graphics/Bitmap;

.field private itemPopupName:Ljava/lang/String;

.field private message:Ljava/lang/String;

.field private final paint:Landroid/graphics/Paint;

.field private panX:F

.field private panY:F

.field private final pinch:Landroid/view/ScaleGestureDetector;

.field private volatile refresh:I

.field private zoom:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 37
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 20
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->paint:Landroid/graphics/Paint;

    .line 28
    iput-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->following:Z

    .line 29
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->zoom:F

    .line 30
    const-string v0, "Waiting for A Link to the Past GBA"

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->message:Ljava/lang/String;

    .line 31
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->hits:Ljava/util/ArrayList;

    .line 37
    const/4 v0, 0x7

    const/16 v1, 0x11

    const/4 v2, 0x2

    invoke-static {v2, v0, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->setBackgroundColor(I)V

    .line 38
    new-instance v0, Landroid/view/ScaleGestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$1;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$1;-><init>(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    .line 47
    new-instance v0, Landroid/view/GestureDetector;

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$2;

    invoke-direct {v1, p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$2;-><init>(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;)V

    invoke-direct {v0, p1, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->gestures:Landroid/view/GestureDetector;

    .line 64
    return-void
.end method

.method static synthetic access$000(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;)F
    .locals 0

    .line 18
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->scale()F

    move-result p0

    return p0
.end method

.method static synthetic access$100(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;)F
    .locals 0

    .line 18
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->zoom:F

    return p0
.end method

.method static synthetic access$1000(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;)I
    .locals 0

    .line 18
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->filter:I

    return p0
.end method

.method static synthetic access$1002(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;I)I
    .locals 0

    .line 18
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->filter:I

    return p1
.end method

.method static synthetic access$102(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;F)F
    .locals 0

    .line 18
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->zoom:F

    return p1
.end method

.method static synthetic access$1108(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;)I
    .locals 2

    .line 18
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->refresh:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->refresh:I

    return v0
.end method

.method static synthetic access$1200(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;FF)Z
    .locals 0

    .line 18
    invoke-direct {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->showActor(FF)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1300(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;FF)Z
    .locals 0

    .line 18
    invoke-direct {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->showItemAt(FF)Z

    move-result p0

    return p0
.end method

.method static synthetic access$200(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;)F
    .locals 0

    .line 18
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->panX:F

    return p0
.end method

.method static synthetic access$202(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;F)F
    .locals 0

    .line 18
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->panX:F

    return p1
.end method

.method static synthetic access$224(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;F)F
    .locals 1

    .line 18
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->panX:F

    sub-float/2addr v0, p1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->panX:F

    return v0
.end method

.method static synthetic access$300(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;)F
    .locals 0

    .line 18
    iget p0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->panY:F

    return p0
.end method

.method static synthetic access$302(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;F)F
    .locals 0

    .line 18
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->panY:F

    return p1
.end method

.method static synthetic access$324(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;F)F
    .locals 1

    .line 18
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->panY:F

    sub-float/2addr v0, p1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->panY:F

    return v0
.end method

.method static synthetic access$402(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;Z)Z
    .locals 0

    .line 18
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->following:Z

    return p1
.end method

.method static synthetic access$500(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;)Landroid/view/ScaleGestureDetector;
    .locals 0

    .line 18
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    return-object p0
.end method

.method static synthetic access$602(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 18
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->browse:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$700(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;)V
    .locals 0

    .line 18
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->center()V

    return-void
.end method

.method static synthetic access$800(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;F)F
    .locals 0

    .line 18
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->dp(F)F

    move-result p0

    return p0
.end method

.method static synthetic access$900(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;)V
    .locals 0

    .line 18
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->showMaps()V

    return-void
.end method

.method private static addPlacements(Ljava/util/List;Lorg/json/JSONArray;II)V
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;",
            ">;",
            "Lorg/json/JSONArray;",
            "II)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 205
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 206
    move-object v2, p1

    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "special"

    invoke-virtual {v3, v4, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_0

    move-object v3, p0

    goto :goto_1

    .line 207
    :cond_0
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;

    const-string v5, "type"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    const-string v5, "x"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    add-int v7, p2, v5

    const-string v5, "y"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    add-int v8, p3, v5

    const-string v5, "name"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-string v5, "category"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const-string v5, "floor"

    invoke-virtual {v3, v5, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v13

    const/4 v9, -0x1

    const-string v10, "spawn"

    move-object v5, v4

    invoke-direct/range {v5 .. v13}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    move-object v3, p0

    invoke-interface {p0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 205
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 209
    :cond_1
    return-void
.end method

.method private center()V
    .locals 8

    .line 215
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->scale()F

    move-result v0

    .line 216
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;

    iget-boolean v1, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;->live:Z

    const-string v2, "width"

    const/high16 v3, 0x40000000    # 2.0f

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;->snapshot:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->x:I

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;->map:Lorg/json/JSONObject;

    const-string v5, "originX"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    sub-int/2addr v1, v4

    int-to-float v1, v1

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;->map:Lorg/json/JSONObject;

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v3

    .line 217
    :goto_0
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;

    iget-boolean v4, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;->live:Z

    const-string v5, "height"

    if-eqz v4, :cond_2

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;->snapshot:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->y:I

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;->map:Lorg/json/JSONObject;

    const-string v7, "originY"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v6

    sub-int/2addr v4, v6

    int-to-float v4, v4

    goto :goto_1

    :cond_2
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;->map:Lorg/json/JSONObject;

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v3

    .line 219
    :goto_1
    iget v6, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->zoom:F

    const/high16 v7, 0x3f800000    # 1.0f

    cmpg-float v6, v6, v7

    if-gtz v6, :cond_3

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;->map:Lorg/json/JSONObject;

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v3

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;->map:Lorg/json/JSONObject;

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    int-to-float v2, v2

    div-float v4, v2, v3

    .line 220
    :cond_3
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v3

    mul-float/2addr v1, v0

    sub-float/2addr v2, v1

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->panX:F

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->mapTop()F

    move-result v1

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->mapBottom()F

    move-result v2

    add-float/2addr v1, v2

    div-float/2addr v1, v3

    mul-float/2addr v4, v0

    sub-float/2addr v1, v4

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->panY:F

    .line 221
    return-void
.end method

.method private static displayKey(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;)Ljava/lang/String;
    .locals 0

    .line 183
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->displayKey()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private dp(F)F
    .locals 1

    .line 210
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    return p1
.end method

.method private drawItemPopup(Landroid/graphics/Canvas;)V
    .locals 19

    .line 305
    move-object/from16 v0, p0

    move-object/from16 v9, p1

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->itemPopupName:Ljava/lang/String;

    if-eqz v1, :cond_2

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iget-wide v3, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->itemPopupExpires:J

    cmp-long v1, v1, v3

    if-ltz v1, :cond_0

    goto/16 :goto_0

    .line 306
    :cond_0
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->paint:Landroid/graphics/Paint;

    const-string v2, "monospace"

    const/4 v3, 0x1

    invoke-static {v2, v3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x41a00000    # 20.0f

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->dp(F)F

    move-result v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 307
    const/high16 v1, 0x42200000    # 40.0f

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->dp(F)F

    move-result v1

    const/high16 v3, 0x41600000    # 14.0f

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->dp(F)F

    move-result v3

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v0, v10}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->dp(F)F

    move-result v4

    .line 308
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->getWidth()I

    move-result v5

    int-to-float v5, v5

    const v6, 0x3f51eb85    # 0.82f

    mul-float/2addr v5, v6

    const/high16 v11, 0x40000000    # 2.0f

    mul-float v6, v3, v11

    add-float/2addr v6, v1

    add-float/2addr v6, v4

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->paint:Landroid/graphics/Paint;

    iget-object v8, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->itemPopupName:Ljava/lang/String;

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v7

    add-float/2addr v6, v7

    div-float/2addr v5, v6

    const/high16 v6, 0x40200000    # 2.5f

    invoke-static {v6, v5}, Ljava/lang/Math;->min(FF)F

    move-result v5

    .line 309
    mul-float v12, v1, v5

    mul-float v13, v3, v5

    mul-float v14, v4, v5

    .line 310
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->paint:Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->dp(F)F

    move-result v2

    mul-float/2addr v2, v5

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    mul-float v1, v13, v11

    add-float/2addr v1, v12

    add-float/2addr v1, v14

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->paint:Landroid/graphics/Paint;

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->itemPopupName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v2

    add-float/2addr v1, v2

    .line 311
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v2, v1

    div-float v15, v2, v11

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->mapTop()F

    move-result v2

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->mapBottom()F

    move-result v3

    add-float/2addr v2, v3

    sub-float/2addr v2, v12

    div-float v16, v2, v11

    const/high16 v2, 0x41400000    # 12.0f

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->dp(F)F

    move-result v2

    .line 312
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->paint:Landroid/graphics/Paint;

    const v4, -0x66fdf8ef

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 313
    sub-float v3, v15, v2

    sub-float v4, v16, v2

    add-float/2addr v1, v15

    add-float v5, v1, v2

    add-float v17, v16, v12

    add-float v6, v17, v2

    const/high16 v1, 0x41000000    # 8.0f

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->dp(F)F

    move-result v7

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->dp(F)F

    move-result v8

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move-object/from16 v18, v2

    move v2, v3

    move v3, v4

    move v4, v5

    move v5, v6

    move v6, v7

    move v7, v8

    move-object/from16 v8, v18

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 314
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v7, -0x1

    invoke-virtual {v1, v7}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 315
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->itemPopupIcon:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_1

    .line 316
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->itemPopupIcon:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float v1, v12, v1

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->itemPopupIcon:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float v2, v12, v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 317
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->itemPopupIcon:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v1

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->itemPopupIcon:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v1

    .line 318
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->itemPopupIcon:Landroid/graphics/Bitmap;

    new-instance v4, Landroid/graphics/RectF;

    sub-float v5, v12, v2

    div-float/2addr v5, v11

    add-float/2addr v5, v15

    sub-float v6, v12, v3

    div-float/2addr v6, v11

    add-float v6, v16, v6

    add-float/2addr v2, v12

    div-float/2addr v2, v11

    add-float/2addr v2, v15

    add-float/2addr v3, v12

    div-float/2addr v3, v11

    add-float v3, v16, v3

    invoke-direct {v4, v5, v6, v2, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v9, v1, v3, v4, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 320
    :cond_1
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->paint:Landroid/graphics/Paint;

    const v2, -0x888889

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    add-float/2addr v15, v12

    add-float v2, v15, v13

    add-float/2addr v14, v2

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move/from16 v3, v16

    move v4, v14

    move/from16 v5, v17

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 321
    add-float/2addr v14, v13

    div-float/2addr v12, v11

    add-float v16, v16, v12

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->ascent()F

    move-result v1

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->descent()F

    move-result v2

    add-float/2addr v1, v2

    div-float/2addr v1, v11

    sub-float v1, v16, v1

    .line 322
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->paint:Landroid/graphics/Paint;

    const v3, -0xdcdcdd

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->itemPopupName:Ljava/lang/String;

    invoke-direct {v0, v10}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->dp(F)F

    move-result v3

    add-float/2addr v3, v14

    invoke-direct {v0, v10}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->dp(F)F

    move-result v4

    add-float/2addr v4, v1

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v9, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 323
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->itemPopupName:Ljava/lang/String;

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v9, v2, v14, v1, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 324
    return-void

    .line 305
    :cond_2
    :goto_0
    return-void
.end method

.method private mapBottom()F
    .locals 2

    .line 212
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x42280000    # 42.0f

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->dp(F)F

    move-result v1

    sub-float/2addr v0, v1

    return v0
.end method

.method private mapTop()F
    .locals 1

    .line 211
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->embedded:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/high16 v0, 0x41f00000    # 30.0f

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->dp(F)F

    move-result v0

    :goto_0
    return v0
.end method

.method private static pickupItem(I)I
    .locals 0

    .line 281
    packed-switch p0, :pswitch_data_0

    .line 286
    :pswitch_0
    const/4 p0, -0x1

    return p0

    .line 285
    :pswitch_1
    const/16 p0, 0x17

    return p0

    :pswitch_2
    const/16 p0, 0x3e

    return p0

    :pswitch_3
    const/16 p0, 0x32

    return p0

    :pswitch_4
    const/16 p0, 0x24

    return p0

    .line 284
    :pswitch_5
    const/16 p0, 0x44

    return p0

    :pswitch_6
    const/16 p0, 0x45

    return p0

    .line 283
    :pswitch_7
    const/16 p0, 0x28

    return p0

    :pswitch_8
    const/16 p0, 0x27

    return p0

    :pswitch_9
    const/16 p0, 0x36

    return p0

    .line 282
    :pswitch_a
    const/16 p0, 0x35

    return p0

    :pswitch_b
    const/16 p0, 0x34

    return p0

    :pswitch_c
    const/16 p0, 0x42

    return p0

    nop

    :pswitch_data_0
    .packed-switch 0xd8
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_6
        :pswitch_5
        :pswitch_5
        :pswitch_0
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method private static placements(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;Ljava/lang/String;Lorg/json/JSONObject;I)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;",
            "Ljava/lang/String;",
            "Lorg/json/JSONObject;",
            "I)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 185
    const/4 v0, 0x0

    const/4 v1, 0x3

    if-ne p3, v1, :cond_0

    :goto_0
    goto :goto_1

    :cond_0
    const/4 v1, 0x2

    if-ne p3, v1, :cond_1

    goto :goto_0

    :cond_1
    move v1, v0

    .line 186
    :goto_1
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v2, ":"

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->placements:Ljava/util/HashMap;

    invoke-virtual {v2, p3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    if-eqz v2, :cond_2

    return-object v2

    .line 187
    :cond_2
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 188
    const-string v3, "room:"

    invoke-virtual {p1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    const-string v4, "actors"

    if-eqz v3, :cond_3

    invoke-virtual {p2, v4}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    invoke-static {v2, p1, v0, v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->addPlacements(Ljava/util/List;Lorg/json/JSONArray;II)V

    goto/16 :goto_3

    .line 190
    :cond_3
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->catalog:Lorg/json/JSONObject;

    const-string v5, "overworldSpawns"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, ""

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 191
    const-string v3, "atlas:"

    invoke-virtual {p1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 192
    const/4 p2, 0x6

    invoke-virtual {p1, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    mul-int/lit8 p1, p1, 0x40

    .line 193
    move p2, p1

    :goto_2
    add-int/lit8 v0, p1, 0x40

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    invoke-static {v0, v3}, Ljava/lang/Math;->min(II)I

    move-result v0

    if-ge p2, v0, :cond_4

    .line 194
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->maps:Ljava/util/HashMap;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "world:"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/json/JSONObject;

    .line 195
    invoke-virtual {v1, p2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    const-string v5, "originX"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    const-string v6, "originY"

    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    invoke-static {v2, v3, v5, v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->addPlacements(Ljava/util/List;Lorg/json/JSONArray;II)V

    .line 193
    add-int/lit8 p2, p2, 0x1

    goto :goto_2

    .line 197
    :cond_4
    goto :goto_3

    .line 198
    :cond_5
    const-string p1, "canonical"

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p1

    .line 199
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result p2

    if-ge p1, p2, :cond_6

    invoke-virtual {v1, p1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    invoke-static {v2, p1, v0, v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->addPlacements(Ljava/util/List;Lorg/json/JSONArray;II)V

    .line 202
    :cond_6
    :goto_3
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->placements:Ljava/util/HashMap;

    invoke-virtual {p0, p3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v2
.end method

.method private poll(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;)V
    .locals 34

    .line 104
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v0, ":"

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;

    if-ne v3, v2, :cond_26

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->isShown()Z

    move-result v3

    if-nez v3, :cond_0

    goto/16 :goto_15

    .line 106
    :cond_0
    const/16 v3, 0x8

    const/4 v4, 0x1

    :try_start_0
    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;

    invoke-virtual {v5}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->read()Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;

    move-result-object v12

    .line 107
    if-nez v12, :cond_3

    .line 108
    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;

    iget-boolean v0, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->recognizedGame:Z

    if-eqz v0, :cond_1

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;

    if-eqz v0, :cond_1

    return-void

    .line 109
    :cond_1
    iget v0, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->misses:I

    add-int/2addr v0, v4

    iput v0, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->misses:I

    if-ne v0, v3, :cond_2

    const-string v0, "Waiting for a stable USA Zelda game screen"

    invoke-direct {v1, v2, v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->publishMessage(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;Ljava/lang/String;)V

    :cond_2
    return-void

    .line 111
    :cond_3
    const/4 v5, 0x0

    iput v5, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->misses:I

    .line 112
    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->browse:Ljava/lang/String;

    if-nez v6, :cond_4

    invoke-static {v12}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->displayKey(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;)Ljava/lang/String;

    move-result-object v6

    goto :goto_0

    :cond_4
    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->browse:Ljava/lang/String;

    :goto_0
    move-object v7, v6

    .line 113
    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->maps:Ljava/util/HashMap;

    invoke-virtual {v6, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    move-object v8, v6

    check-cast v8, Lorg/json/JSONObject;

    .line 114
    if-nez v8, :cond_5

    const-string v0, "Map record unavailable"

    invoke-direct {v1, v2, v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->publishMessage(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;Ljava/lang/String;)V

    return-void

    .line 115
    :cond_5
    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->images:Ljava/util/HashMap;

    invoke-virtual {v6, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/graphics/Bitmap;

    .line 116
    if-nez v6, :cond_8

    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->assets:Ljava/util/HashMap;

    const-string v9, "image"

    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [B

    .line 117
    new-instance v9, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v9}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    sget-object v10, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    iput-object v10, v9, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 118
    array-length v10, v6

    invoke-static {v6, v5, v10, v9}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v6

    .line 119
    if-eqz v6, :cond_7

    .line 120
    iget-object v9, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->images:Ljava/util/HashMap;

    invoke-virtual {v9}, Ljava/util/HashMap;->size()I

    move-result v9

    const/4 v10, 0x4

    if-lt v9, v10, :cond_6

    iget-object v9, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->images:Ljava/util/HashMap;

    invoke-virtual {v9}, Ljava/util/HashMap;->clear()V

    :cond_6
    iget-object v9, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->images:Ljava/util/HashMap;

    invoke-virtual {v9, v7, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 119
    :cond_7
    new-instance v0, Ljava/io/IOException;

    const-string v5, "Invalid map image"

    invoke-direct {v0, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 122
    :cond_8
    :goto_1
    const-string v9, "originX"

    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v9

    const-string v10, "originY"

    invoke-virtual {v8, v10}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v10

    .line 123
    const-string v11, "atlas:"

    invoke-virtual {v7, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    invoke-static {v12}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->displayKey(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v7, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    .line 124
    if-eqz v11, :cond_9

    iget-object v14, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->maps:Ljava/util/HashMap;

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->key()Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lorg/json/JSONObject;

    goto :goto_2

    :cond_9
    move-object v14, v8

    .line 125
    :goto_2
    nop

    .line 126
    if-eqz v13, :cond_d

    .line 127
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->key()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v15, v12, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->theme:I

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v15, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->refresh:I

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;

    move-object/from16 v17, v6

    iget-wide v5, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->backgroundRevision:J

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 128
    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->captureKey:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_a

    .line 129
    const-string v4, "width"

    invoke-virtual {v14, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;

    invoke-virtual {v5, v12, v4}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;->background(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;I)[I

    move-result-object v5

    .line 130
    if-eqz v5, :cond_a

    sget-object v6, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v5, v4, v4, v6}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v4

    iput-object v4, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->liveImage:Landroid/graphics/Bitmap;

    iput-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->captureKey:Ljava/lang/String;

    .line 132
    :cond_a
    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->liveImage:Landroid/graphics/Bitmap;

    if-eqz v4, :cond_c

    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->captureKey:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 133
    if-eqz v11, :cond_b

    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->liveImage:Landroid/graphics/Bitmap;

    move-object/from16 v16, v0

    move-object/from16 v6, v17

    goto :goto_3

    :cond_b
    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->liveImage:Landroid/graphics/Bitmap;

    const/16 v16, 0x0

    goto :goto_3

    .line 135
    :cond_c
    move-object/from16 v6, v17

    const/16 v16, 0x0

    :goto_3
    move-object/from16 v17, v6

    goto :goto_4

    :cond_d
    move-object/from16 v17, v6

    const-string v0, ""

    iput-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->captureKey:Ljava/lang/String;

    const/16 v16, 0x0

    .line 136
    :goto_4
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 137
    iget v4, v12, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->phase:I

    invoke-static {v2, v7, v8, v4}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->placements(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;Ljava/lang/String;Lorg/json/JSONObject;I)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_5
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    if-eqz v5, :cond_13

    :try_start_1
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;

    .line 138
    iget v6, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;->x:I

    iget v15, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;->y:I

    iget v3, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;->type:I

    .line 139
    nop

    .line 140
    if-eqz v13, :cond_10

    move-object/from16 v18, v4

    iget-object v4, v12, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->actors:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_6
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v19

    if-eqz v19, :cond_11

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v19

    move-object/from16 v20, v4

    move-object/from16 v4, v19

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Actor;

    .line 141
    iget v1, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Actor;->type:I

    if-ne v1, v3, :cond_e

    iget v1, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Actor;->x:I

    sub-int/2addr v1, v9

    sub-int/2addr v1, v6

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    move/from16 v19, v3

    const/16 v3, 0x28

    if-ge v1, v3, :cond_f

    iget v1, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Actor;->y:I

    sub-int/2addr v1, v10

    sub-int/2addr v1, v15

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    if-ge v1, v3, :cond_f

    const/4 v1, 0x1

    goto :goto_7

    :cond_e
    move/from16 v19, v3

    :cond_f
    move-object/from16 v1, p0

    move/from16 v3, v19

    move-object/from16 v4, v20

    goto :goto_6

    .line 140
    :cond_10
    move-object/from16 v18, v4

    .line 142
    :cond_11
    const/4 v1, 0x0

    :goto_7
    if-nez v1, :cond_12

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 143
    :cond_12
    const/16 v3, 0x8

    move-object/from16 v1, p0

    move-object/from16 v4, v18

    goto :goto_5

    .line 144
    :cond_13
    const-string v1, "room:"

    invoke-virtual {v7, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    const-string v3, "name"

    if-eqz v1, :cond_19

    .line 145
    :try_start_2
    iget-object v1, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->chests:Ljava/util/HashMap;

    const-string v5, "room"

    invoke-virtual {v8, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    .line 146
    if-eqz v1, :cond_19

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_8
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_19

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/json/JSONObject;

    .line 147
    const-string v6, "x"

    const/4 v15, -0x1

    invoke-virtual {v5, v6, v15}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    const-string v4, "y"

    invoke-virtual {v5, v4, v15}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    const-string v15, "index"

    invoke-virtual {v5, v15}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v15

    .line 148
    if-eqz v13, :cond_14

    move-object/from16 v19, v1

    const/4 v1, 0x6

    if-ge v15, v1, :cond_15

    iget-object v1, v12, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->chestLocations:[I

    aget v1, v1, v15

    .line 149
    if-eqz v1, :cond_15

    const v15, 0x8000

    and-int/2addr v15, v1

    if-nez v15, :cond_15

    and-int/lit8 v4, v1, 0x7f

    div-int/lit8 v4, v4, 0x2

    const/16 v6, 0x8

    mul-int/2addr v4, v6

    and-int/lit16 v1, v1, 0x1fff

    shr-int/lit8 v1, v1, 0x7

    mul-int/2addr v1, v6

    move/from16 v23, v1

    move/from16 v22, v4

    goto :goto_9

    .line 148
    :cond_14
    move-object/from16 v19, v1

    .line 150
    :cond_15
    move/from16 v23, v4

    move/from16 v22, v6

    :goto_9
    if-ltz v22, :cond_18

    if-gez v23, :cond_16

    goto :goto_b

    .line 151
    :cond_16
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;

    const-string v25, "chest"

    invoke-virtual {v5, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v26

    const-string v27, "chest"

    const-string v4, "floor"

    const/4 v6, 0x0

    invoke-virtual {v5, v4, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v28

    const-string v4, "itemId"

    invoke-virtual {v5, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v29

    const-string v4, "big"

    const/4 v6, 0x0

    invoke-virtual {v5, v4, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_17

    const/16 v4, 0x20

    goto :goto_a

    :cond_17
    const/16 v4, 0x10

    :goto_a
    move/from16 v30, v4

    const/16 v21, -0x1

    const/16 v24, -0x1

    move-object/from16 v20, v1

    invoke-direct/range {v20 .. v30}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 152
    move-object/from16 v1, v19

    goto/16 :goto_8

    .line 150
    :cond_18
    :goto_b
    move-object/from16 v1, v19

    goto/16 :goto_8

    .line 154
    :cond_19
    invoke-virtual {v12}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->key()Ljava/lang/String;

    move-result-object v1

    .line 155
    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->remembered:Ljava/util/HashMap;

    invoke-virtual {v4, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/HashMap;

    .line 156
    if-nez v4, :cond_1a

    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->remembered:Ljava/util/HashMap;

    invoke-virtual {v5, v1, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 157
    :cond_1a
    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 158
    const-string v6, "category"

    if-eqz v13, :cond_1c

    .line 159
    :try_start_3
    iget-object v15, v12, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->actors:Ljava/util/List;

    invoke-interface {v15}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_c
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v19

    if-eqz v19, :cond_1b

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v19

    move-object/from16 v20, v15

    move-object/from16 v15, v19

    check-cast v15, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Actor;

    .line 160
    move-object/from16 v19, v12

    iget v12, v15, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Actor;->slot:I

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v5, v12}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    iget v12, v15, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Actor;->slot:I

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-virtual {v4, v12, v15}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 161
    iget-object v12, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->types:Lorg/json/JSONArray;

    move-object/from16 v21, v4

    iget v4, v15, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Actor;->type:I

    invoke-virtual {v12, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 162
    new-instance v12, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;

    move-object/from16 v31, v14

    iget v14, v15, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Actor;->type:I

    move-object/from16 v32, v8

    iget v8, v15, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Actor;->x:I

    sub-int v24, v8, v9

    iget v8, v15, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Actor;->y:I

    sub-int v25, v8, v10

    iget v8, v15, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Actor;->hp:I

    const-string v27, "live"

    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v28

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v29

    const/16 v30, -0x1

    move-object/from16 v22, v12

    move/from16 v23, v14

    move/from16 v26, v8

    invoke-direct/range {v22 .. v30}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {v0, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 163
    move-object/from16 v12, v19

    move-object/from16 v15, v20

    move-object/from16 v4, v21

    move-object/from16 v14, v31

    move-object/from16 v8, v32

    goto :goto_c

    .line 159
    :cond_1b
    move-object/from16 v32, v8

    move-object/from16 v19, v12

    move-object/from16 v31, v14

    goto :goto_d

    .line 158
    :cond_1c
    move-object/from16 v32, v8

    move-object/from16 v19, v12

    move-object/from16 v31, v14

    .line 165
    :goto_d
    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->remembered:Ljava/util/HashMap;

    invoke-virtual {v4}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_e
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_23

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/Map$Entry;

    .line 166
    invoke-interface {v8}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    invoke-virtual {v12, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_1e

    if-eqz v11, :cond_1d

    invoke-interface {v8}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    const-string v14, "world:"

    invoke-virtual {v12, v14}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_1d

    .line 167
    invoke-interface {v8}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    const/4 v14, 0x6

    invoke-virtual {v12, v14}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v12

    div-int/lit8 v12, v12, 0x40

    invoke-virtual {v7, v14}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v15

    invoke-static {v15}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v15

    if-eq v12, v15, :cond_1f

    goto :goto_e

    .line 166
    :cond_1d
    const/4 v14, 0x6

    goto :goto_e

    :cond_1e
    const/4 v14, 0x6

    .line 168
    :cond_1f
    invoke-interface {v8}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/HashMap;

    invoke-virtual {v12}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v12

    invoke-interface {v12}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_f
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_22

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Actor;

    if-eqz v13, :cond_21

    invoke-interface {v8}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v18

    move-object/from16 v14, v18

    check-cast v14, Ljava/lang/String;

    invoke-virtual {v14, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_21

    iget v14, v15, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Actor;->slot:I

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-virtual {v5, v14}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_20

    goto :goto_10

    :cond_20
    move-object/from16 v18, v1

    move-object/from16 v30, v4

    move-object/from16 v33, v5

    goto :goto_11

    .line 169
    :cond_21
    :goto_10
    iget-object v14, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->types:Lorg/json/JSONArray;

    move-object/from16 v18, v1

    iget v1, v15, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Actor;->type:I

    invoke-virtual {v14, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    .line 170
    new-instance v14, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;

    move-object/from16 v30, v4

    iget v4, v15, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Actor;->type:I

    move-object/from16 v33, v5

    iget v5, v15, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Actor;->x:I

    sub-int v23, v5, v9

    iget v5, v15, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Actor;->y:I

    sub-int v24, v5, v10

    const-string v26, "last seen"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v27

    invoke-virtual {v1, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v28

    const/16 v29, -0x1

    const/16 v25, -0x1

    move-object/from16 v21, v14

    move/from16 v22, v4

    invoke-direct/range {v21 .. v29}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;-><init>(IIIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {v0, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 168
    :goto_11
    move-object/from16 v1, v18

    move-object/from16 v4, v30

    move-object/from16 v5, v33

    const/4 v14, 0x6

    goto :goto_f

    .line 172
    :cond_22
    move-object/from16 v18, v1

    move-object/from16 v30, v4

    move-object/from16 v33, v5

    goto/16 :goto_e

    .line 173
    :cond_23
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;

    move-object v6, v1

    move-object/from16 v8, v32

    move-object/from16 v9, v17

    move-object/from16 v10, v16

    move-object/from16 v11, v31

    move-object/from16 v12, v19

    move-object v14, v0

    invoke-direct/range {v6 .. v14}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;-><init>(Ljava/lang/String;Lorg/json/JSONObject;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Lorg/json/JSONObject;Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;ZLjava/util/ArrayList;)V

    .line 174
    iput-object v1, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;

    .line 175
    iget-object v0, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->queued:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_24

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$$ExternalSyntheticLambda3;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    move-object/from16 v1, p0

    :try_start_4
    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$$ExternalSyntheticLambda3;-><init>(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;)V

    invoke-virtual {v1, v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->post(Ljava/lang/Runnable;)Z
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    goto :goto_13

    :cond_24
    move-object/from16 v1, p0

    goto :goto_13

    .line 181
    :catch_0
    move-exception v0

    move-object/from16 v1, p0

    goto :goto_12

    :catch_1
    move-exception v0

    :goto_12
    iget v0, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->misses:I

    const/4 v3, 0x1

    add-int/2addr v0, v3

    iput v0, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->misses:I

    const/16 v3, 0x8

    if-ne v0, v3, :cond_25

    const-string v0, "Waiting for RetroArch memory connection"

    invoke-direct {v1, v2, v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->publishMessage(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;Ljava/lang/String;)V

    goto :goto_14

    :cond_25
    :goto_13
    nop

    .line 182
    :goto_14
    return-void

    .line 104
    :cond_26
    :goto_15
    return-void
.end method

.method private publishMessage(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;Ljava/lang/String;)V
    .locals 1

    .line 102
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$$ExternalSyntheticLambda1;-><init>(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private scale()F
    .locals 6

    .line 213
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;

    if-nez v0, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->zoom:F

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;->map:Lorg/json/JSONObject;

    const-string v3, "width"

    const/16 v4, 0x200

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->mapBottom()F

    move-result v2

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->mapTop()F

    move-result v3

    sub-float/2addr v2, v3

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;->map:Lorg/json/JSONObject;

    const-string v5, "height"

    invoke-virtual {v3, v5, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    mul-float/2addr v0, v1

    :goto_0
    return v0
.end method

.method private showActor(FF)Z
    .locals 7

    .line 268
    invoke-direct {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->showItemAt(FF)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 269
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->hits:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    sub-int/2addr v0, v1

    :goto_0
    if-ltz v0, :cond_5

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->hits:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Hit;

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Hit;->x:F

    sub-float/2addr v3, p1

    float-to-double v3, v3

    iget v5, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Hit;->y:F

    sub-float/2addr v5, p2

    float-to-double v5, v5

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v3

    const/high16 v5, 0x41900000    # 18.0f

    invoke-direct {p0, v5}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->dp(F)F

    move-result v5

    float-to-double v5, v5

    cmpl-double v3, v3, v5

    if-lez v3, :cond_1

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .line 270
    :cond_1
    iget-object p1, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Hit;->actor:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;

    .line 271
    new-instance p2, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p2, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;->name:Ljava/lang/String;

    invoke-virtual {p2, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Type "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    iget v3, p1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;->type:I

    .line 272
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "%02X"

    invoke-static {v2, v4, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " | "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;->status:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\nMap X "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;->x:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", Y "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;->y:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 273
    iget v2, p1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;->hp:I

    if-ltz v2, :cond_2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\nHP "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;->hp:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_2
    const-string v2, ""

    :goto_1
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 274
    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;->status:Ljava/lang/String;

    const-string v3, "live"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const-string p1, "Current loaded actor, including actors outside the camera."

    goto :goto_2

    .line 275
    :cond_3
    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;->status:Ljava/lang/String;

    const-string v2, "spawn"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    const-string p1, "ROM placement. Story, room and defeated-state flags can change whether it appears."

    goto :goto_2

    .line 276
    :cond_4
    const-string p1, "Last observed position. This actor may have moved, despawned or been defeated."

    :goto_2
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 271
    invoke-virtual {p2, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 277
    const-string p2, "Close"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return v1

    .line 278
    :cond_5
    const/4 p1, 0x0

    return p1
.end method

.method private showItemAt(FF)Z
    .locals 10

    .line 290
    nop

    .line 291
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->hits:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    const v2, 0x7f7fffff    # Float.MAX_VALUE

    move-object v3, v1

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Hit;

    .line 292
    iget-object v5, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Hit;->actor:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;->category:Ljava/lang/String;

    const-string v6, "item"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_0

    iget-object v5, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Hit;->actor:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;->category:Ljava/lang/String;

    const-string v6, "chest"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_0

    goto :goto_0

    .line 293
    :cond_0
    iget v5, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Hit;->x:F

    sub-float v5, p1, v5

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    iget v6, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Hit;->size:F

    const/high16 v7, 0x40000000    # 2.0f

    div-float/2addr v6, v7

    sub-float/2addr v5, v6

    const/4 v6, 0x0

    invoke-static {v6, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    iget v8, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Hit;->y:F

    sub-float v8, p2, v8

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v8

    iget v9, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Hit;->size:F

    div-float/2addr v9, v7

    sub-float/2addr v8, v9

    invoke-static {v6, v8}, Ljava/lang/Math;->max(FF)F

    move-result v6

    .line 294
    mul-float/2addr v5, v5

    mul-float/2addr v6, v6

    add-float/2addr v5, v6

    iget v6, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Hit;->x:F

    sub-float v6, p1, v6

    iget v7, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Hit;->x:F

    sub-float v7, p1, v7

    mul-float/2addr v6, v7

    iget v7, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Hit;->y:F

    sub-float v7, p2, v7

    iget v8, v4, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Hit;->y:F

    sub-float v8, p2, v8

    mul-float/2addr v7, v8

    add-float/2addr v6, v7

    .line 295
    const/high16 v7, 0x41a00000    # 20.0f

    invoke-direct {p0, v7}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->dp(F)F

    move-result v8

    invoke-direct {p0, v7}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->dp(F)F

    move-result v7

    mul-float/2addr v8, v7

    cmpg-float v5, v5, v8

    if-gtz v5, :cond_1

    cmpg-float v5, v6, v2

    if-gez v5, :cond_1

    move-object v3, v4

    move v2, v6

    .line 296
    :cond_1
    goto :goto_0

    .line 297
    :cond_2
    if-nez v3, :cond_3

    const/4 p1, 0x0

    return p1

    .line 298
    :cond_3
    iget-object p1, v3, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Hit;->actor:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;->name:Ljava/lang/String;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->itemPopupName:Ljava/lang/String;

    .line 299
    iget-object p1, v3, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Hit;->actor:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;->itemId:I

    if-ltz p1, :cond_4

    iget-object p1, v3, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Hit;->actor:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;->itemId:I

    goto :goto_1

    :cond_4
    iget-object p1, v3, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Hit;->actor:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;->type:I

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->pickupItem(I)I

    move-result p1

    .line 300
    :goto_1
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;

    if-nez p2, :cond_5

    goto :goto_2

    :cond_5
    iget-object p2, p2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->itemIcons:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    move-object v1, p1

    check-cast v1, Landroid/graphics/Bitmap;

    :goto_2
    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->itemPopupIcon:Landroid/graphics/Bitmap;

    .line 301
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    const-wide/16 v0, 0x9c4

    add-long/2addr p1, v0

    iput-wide p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->itemPopupExpires:J

    .line 302
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->invalidate()V

    invoke-virtual {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->postInvalidateDelayed(J)V

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->performClick()Z

    const/4 p1, 0x1

    return p1
.end method

.method private showMaps()V
    .locals 7

    .line 326
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;

    if-eqz v0, :cond_4

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->catalog:Lorg/json/JSONObject;

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 327
    :cond_0
    const/16 v0, 0x192

    new-array v1, v0, [Ljava/lang/String;

    new-array v0, v0, [Ljava/lang/String;

    .line 328
    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_0
    const/4 v5, 0x2

    if-ge v3, v5, :cond_1

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "atlas:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v1, v4

    aget-object v5, v1, v4

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->title(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v0, v4

    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 329
    :cond_1
    const/16 v3, 0x80

    :goto_1
    const/16 v5, 0x90

    if-ge v3, v5, :cond_2

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "world:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    aput-object v5, v1, v4

    aget-object v5, v1, v4

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->title(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v0, v4

    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 330
    :cond_2
    nop

    :goto_2
    const/16 v3, 0x180

    if-ge v2, v3, :cond_3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "room:"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v4

    aget-object v3, v1, v4

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->title(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v0, v4

    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 331
    :cond_3
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v3, "Zelda maps"

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;[Ljava/lang/String;)V

    invoke-virtual {v2, v0, v3}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 332
    const-string v1, "Close"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 333
    return-void

    .line 326
    :cond_4
    :goto_3
    return-void
.end method

.method private static title(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 266
    const-string v0, ":"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    aget-object v1, p0, v0

    const-string v2, "atlas"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    aget-object p0, p0, v2

    const-string v0, "0"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p0, "Light World"

    goto :goto_0

    :cond_0
    const-string p0, "Dark World"

    :goto_0
    return-object p0

    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v0, p0, v0

    const-string v3, "room"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "Interior "

    goto :goto_1

    :cond_2
    const-string v0, "Special area "

    :goto_1
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    aget-object p0, p0, v2

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v2, "%03X"

    invoke-static {v1, v2, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public hasDetectedGame()Z
    .locals 1

    .line 335
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->detected:Z

    return v0
.end method

.method public hudTelemetry()Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;
    .locals 8

    .line 338
    new-instance v6, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->message:Ljava/lang/String;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;

    const-string v2, ""

    if-nez v0, :cond_0

    move-object v3, v2

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;->key:Ljava/lang/String;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->title(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v3, v0

    :goto_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;

    if-nez v0, :cond_1

    move-object v4, v2

    goto :goto_1

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "X "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;->snapshot:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->x:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " Y "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;->snapshot:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->y:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v4, v0

    :goto_1
    const/4 v0, 0x0

    new-array v5, v0, [Z

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v7

    move-object v0, v6

    move-object v2, v3

    move-object v3, v4

    move-object v4, v5

    move-object v5, v7

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/HudTelemetry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[ZLjava/util/List;)V

    return-object v6
.end method

.method synthetic lambda$onAttachedToWindow$0$com-chimeragaming-pixelnavigator-games-zeldaalttp-AlttpTrackingView(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;)V
    .locals 0

    .line 98
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->poll(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;)V

    return-void
.end method

.method synthetic lambda$onAttachedToWindow$1$com-chimeragaming-pixelnavigator-games-zeldaalttp-AlttpTrackingView(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;)V
    .locals 9

    .line 70
    :try_start_0
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "games/zelda_a_link_to_the_past_gba/maps/zelda_a_link_to_the_past_gba_maps_usa_definitive.zip"

    invoke-direct {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;-><init>(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 71
    :cond_0
    :goto_0
    :try_start_1
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_3

    .line 72
    invoke-virtual {v1}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "maps/"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v1}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_0

    .line 73
    :cond_1
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v4, 0x2000

    new-array v4, v4, [B

    .line 74
    :goto_1
    invoke-virtual {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->read([B)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_2

    invoke-virtual {v3, v4, v2, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_1

    .line 75
    :cond_2
    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->assets:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 76
    goto :goto_0

    .line 77
    :cond_3
    :try_start_2
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->close()V

    .line 78
    new-instance v0, Lorg/json/JSONObject;

    new-instance v1, Ljava/lang/String;

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->assets:Ljava/util/HashMap;

    const-string v4, "maps/catalog.json"

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    const-string v4, "UTF-8"

    invoke-direct {v1, v3, v4}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->catalog:Lorg/json/JSONObject;

    .line 79
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->catalog:Lorg/json/JSONObject;

    const-string v1, "rooms"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->catalog:Lorg/json/JSONObject;

    const-string v3, "worlds"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 80
    move v3, v2

    :goto_2
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    const-string v5, "room"

    if-ge v3, v4, :cond_4

    :try_start_3
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    iget-object v6, p1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->maps:Ljava/util/HashMap;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "room:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 81
    :cond_4
    move v0, v2

    :goto_3
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v0, v3, :cond_5

    invoke-virtual {v1, v0}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    iget-object v4, p1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->maps:Ljava/util/HashMap;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "world:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "area"

    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 82
    :cond_5
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->catalog:Lorg/json/JSONObject;

    const-string v1, "atlases"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 83
    move v1, v2

    :goto_4
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v1, v3, :cond_6

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->maps:Ljava/util/HashMap;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "atlas:"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    invoke-virtual {v3, v4, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 84
    :cond_6
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->catalog:Lorg/json/JSONObject;

    const-string v1, "actorTypes"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->types:Lorg/json/JSONArray;

    .line 85
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->catalog:Lorg/json/JSONObject;

    const-string v1, "chests"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 86
    if-eqz v0, :cond_8

    move v1, v2

    :goto_5
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v1, v3, :cond_8

    .line 87
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    .line 88
    iget-object v6, p1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->chests:Ljava/util/HashMap;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/ArrayList;

    .line 89
    if-nez v6, :cond_7

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    iget-object v7, p1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->chests:Ljava/util/HashMap;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v7, v4, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_7
    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 86
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 91
    :cond_8
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->catalog:Lorg/json/JSONObject;

    const-string v1, "itemIcons"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 92
    if-eqz v0, :cond_a

    move v1, v2

    :goto_6
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v1, v3, :cond_a

    .line 93
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    iget-object v4, p1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->assets:Ljava/util/HashMap;

    const-string v5, "image"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    .line 94
    if-eqz v4, :cond_9

    iget-object v5, p1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->itemIcons:Ljava/util/HashMap;

    const-string v6, "itemId"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    array-length v6, v4

    invoke-static {v4, v2, v6}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-virtual {v5, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 92
    :cond_9
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 96
    :cond_a
    const-string v0, "com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->client:Ljava/lang/Object;

    .line 97
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->client:Ljava/lang/Object;

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;-><init>(Ljava/lang/Object;)V

    iput-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->reader:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState;

    .line 98
    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$$ExternalSyntheticLambda4;

    invoke-direct {v3, p0, p1}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$$ExternalSyntheticLambda4;-><init>(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;)V

    sget-object v8, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0xc

    invoke-interface/range {v2 .. v8}, Ljava/util/concurrent/ScheduledExecutorService;->scheduleWithFixedDelay(Ljava/lang/Runnable;JJLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    .line 99
    goto :goto_8

    .line 70
    :catchall_0
    move-exception v1

    :try_start_4
    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/ui/GameAssetArchive;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_7

    :catchall_1
    move-exception v0

    :try_start_5
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_7
    throw v1
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    .line 99
    :catch_0
    move-exception v0

    const-string v0, "Zelda map package unavailable"

    invoke-direct {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->publishMessage(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;Ljava/lang/String;)V

    .line 100
    :goto_8
    return-void
.end method

.method synthetic lambda$poll$3$com-chimeragaming-pixelnavigator-games-zeldaalttp-AlttpTrackingView(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;)V
    .locals 4

    .line 176
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->queued:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;

    if-eq v0, p1, :cond_0

    return-void

    .line 177
    :cond_0
    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->pending:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;->key:Ljava/lang/String;

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;->key:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    :cond_1
    move v1, v2

    .line 178
    :cond_2
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;

    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->detected:Z

    const-string p1, "A Link to the Past GBA"

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->message:Ljava/lang/String;

    .line 179
    if-eqz v1, :cond_3

    const/high16 p1, 0x3f800000    # 1.0f

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->zoom:F

    iput-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->following:Z

    :cond_3
    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->following:Z

    if-eqz p1, :cond_4

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->center()V

    :cond_4
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->invalidate()V

    .line 180
    return-void
.end method

.method synthetic lambda$publishMessage$2$com-chimeragaming-pixelnavigator-games-zeldaalttp-AlttpTrackingView(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;Ljava/lang/String;)V
    .locals 1

    .line 102
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;

    if-ne v0, p1, :cond_0

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->detected:Z

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->message:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->invalidate()V

    :cond_0
    return-void
.end method

.method synthetic lambda$showMaps$4$com-chimeragaming-pixelnavigator-games-zeldaalttp-AlttpTrackingView([Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 331
    aget-object p1, p1, p3

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->browse:Ljava/lang/String;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->following:Z

    const/high16 p1, 0x3f800000    # 1.0f

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->zoom:F

    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 3

    .line 67
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;-><init>(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$1;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;

    .line 68
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->worker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$$ExternalSyntheticLambda2;-><init>(Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ScheduledExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 101
    return-void
.end method

.method public onCompanionSettingsChanged()V
    .locals 0

    .line 337
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->invalidate()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 334
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->active:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Session;->close()V

    :cond_0
    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->detected:Z

    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 18

    .line 224
    move-object/from16 v0, p0

    move-object/from16 v7, p1

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->hits:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 225
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;

    const/4 v8, -0x1

    if-nez v1, :cond_0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v8}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x41900000    # 18.0f

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->dp(F)F

    move-result v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->message:Ljava/lang/String;

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->dp(F)F

    move-result v2

    const/high16 v3, 0x42100000    # 36.0f

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->dp(F)F

    move-result v3

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void

    .line 226
    :cond_0
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->scale()F

    move-result v9

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->save()I

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->mapTop()F

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->mapBottom()F

    move-result v3

    const/4 v10, 0x0

    invoke-virtual {v7, v10, v1, v2, v3}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    .line 227
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v11, 0x0

    invoke-virtual {v1, v11}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v12, 0xff

    invoke-virtual {v1, v12}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 228
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;->image:Landroid/graphics/Bitmap;

    new-instance v2, Landroid/graphics/RectF;

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->panX:F

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->panY:F

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->panX:F

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;->map:Lorg/json/JSONObject;

    const-string v13, "width"

    invoke-virtual {v6, v13}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v6, v9

    add-float/2addr v5, v6

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->panY:F

    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;

    iget-object v14, v14, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;->map:Lorg/json/JSONObject;

    const-string v15, "height"

    invoke-virtual {v14, v15}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v14

    int-to-float v14, v14

    mul-float/2addr v14, v9

    add-float/2addr v6, v14

    invoke-direct {v2, v3, v4, v5, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v7, v1, v4, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 229
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;->map:Lorg/json/JSONObject;

    const-string v2, "originX"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v14

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;->map:Lorg/json/JSONObject;

    const-string v3, "originY"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v16

    .line 230
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;->overlay:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_1

    .line 231
    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->panX:F

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;->overlayMap:Lorg/json/JSONObject;

    invoke-virtual {v5, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    sub-int/2addr v2, v14

    int-to-float v2, v2

    mul-float/2addr v2, v9

    add-float/2addr v1, v2

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->panY:F

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;->overlayMap:Lorg/json/JSONObject;

    invoke-virtual {v5, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    sub-int v3, v3, v16

    int-to-float v3, v3

    mul-float/2addr v3, v9

    add-float/2addr v2, v3

    .line 232
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;->overlay:Landroid/graphics/Bitmap;

    new-instance v5, Landroid/graphics/RectF;

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;->overlayMap:Lorg/json/JSONObject;

    invoke-virtual {v6, v13}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v6, v9

    add-float/2addr v6, v1

    iget-object v13, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;

    iget-object v13, v13, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;->overlayMap:Lorg/json/JSONObject;

    invoke-virtual {v13, v15}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v13

    int-to-float v13, v13

    mul-float/2addr v13, v9

    add-float/2addr v13, v2

    invoke-direct {v5, v1, v2, v6, v13}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v3, v4, v5, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 234
    :cond_1
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;

    iget-boolean v1, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;->live:Z

    if-eqz v1, :cond_2

    .line 235
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->paint:Landroid/graphics/Paint;

    const v2, -0x66000001

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->dp(F)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 236
    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->panX:F

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;->snapshot:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->cameraX:I

    sub-int/2addr v2, v14

    int-to-float v2, v2

    mul-float/2addr v2, v9

    add-float/2addr v2, v1

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->panY:F

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;->snapshot:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->cameraY:I

    sub-int v3, v3, v16

    int-to-float v3, v3

    mul-float/2addr v3, v9

    add-float/2addr v3, v1

    .line 237
    const/high16 v1, 0x43700000    # 240.0f

    mul-float/2addr v1, v9

    add-float v4, v2, v1

    const/high16 v1, 0x43200000    # 160.0f

    mul-float/2addr v1, v9

    add-float v5, v3, v1

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 239
    :cond_2
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;->markers:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v13, 0x3

    if-eqz v2, :cond_f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;

    .line 240
    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->filter:I

    const-string v5, "npc"

    const/4 v6, 0x1

    if-ne v4, v6, :cond_3

    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;->category:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    goto :goto_0

    .line 241
    :cond_3
    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->filter:I

    const/4 v6, 0x2

    const-string v15, "live"

    if-ne v4, v6, :cond_4

    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;->status:Ljava/lang/String;

    invoke-virtual {v4, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4

    goto :goto_0

    .line 242
    :cond_4
    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->filter:I

    const-string v6, "chest"

    const-string v11, "puzzle"

    const-string v8, "item"

    if-ne v4, v13, :cond_5

    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;->category:Ljava/lang/String;

    invoke-virtual {v4, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;->category:Ljava/lang/String;

    invoke-virtual {v4, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;->category:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    const/4 v8, -0x1

    const/4 v11, 0x0

    goto :goto_0

    .line 243
    :cond_5
    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->panX:F

    iget v13, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;->x:I

    int-to-float v13, v13

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;->size:I

    int-to-float v3, v3

    const/high16 v17, 0x40000000    # 2.0f

    div-float v3, v3, v17

    add-float/2addr v13, v3

    mul-float/2addr v13, v9

    add-float/2addr v4, v13

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->panY:F

    iget v13, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;->y:I

    int-to-float v13, v13

    iget v12, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;->size:I

    int-to-float v12, v12

    div-float v12, v12, v17

    add-float/2addr v13, v12

    mul-float/2addr v13, v9

    add-float/2addr v3, v13

    .line 244
    cmpg-float v12, v4, v10

    if-ltz v12, :cond_e

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->getWidth()I

    move-result v12

    int-to-float v12, v12

    cmpl-float v12, v4, v12

    if-gtz v12, :cond_e

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->mapTop()F

    move-result v12

    cmpg-float v12, v3, v12

    if-ltz v12, :cond_e

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->mapBottom()F

    move-result v12

    cmpl-float v12, v3, v12

    if-lez v12, :cond_6

    const/4 v8, -0x1

    const/4 v11, 0x0

    const/16 v12, 0xff

    goto/16 :goto_0

    .line 245
    :cond_6
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->paint:Landroid/graphics/Paint;

    iget-object v13, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;->category:Ljava/lang/String;

    invoke-virtual {v13, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_7

    const v5, -0xa22001

    goto :goto_2

    :cond_7
    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;->category:Ljava/lang/String;

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_a

    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;->category:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_8

    goto :goto_1

    :cond_8
    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;->category:Ljava/lang/String;

    invoke-virtual {v5, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_9

    const v5, -0x3b5f01

    goto :goto_2

    :cond_9
    const/16 v5, -0x758a

    goto :goto_2

    :cond_a
    :goto_1
    const/16 v5, -0x20a0

    :goto_2
    invoke-virtual {v12, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 246
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->paint:Landroid/graphics/Paint;

    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;->status:Ljava/lang/String;

    const-string v8, "last seen"

    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_b

    const/16 v6, 0x64

    goto :goto_3

    :cond_b
    const/16 v6, 0xff

    :goto_3
    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 247
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->paint:Landroid/graphics/Paint;

    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;->status:Ljava/lang/String;

    invoke-virtual {v6, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_c

    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    goto :goto_4

    :cond_c
    sget-object v6, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    :goto_4
    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v6, 0x3fc00000    # 1.5f

    invoke-direct {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->dp(F)F

    move-result v6

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 248
    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;->status:Ljava/lang/String;

    invoke-virtual {v5, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_d

    const/high16 v5, 0x40800000    # 4.0f

    goto :goto_5

    :cond_d
    const/high16 v5, 0x40a00000    # 5.0f

    :goto_5
    invoke-direct {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->dp(F)F

    move-result v5

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v4, v3, v5, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 249
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->paint:Landroid/graphics/Paint;

    const/16 v6, 0xff

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->paint:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 250
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->hits:Ljava/util/ArrayList;

    new-instance v8, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Hit;

    iget v11, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;->size:I

    int-to-float v11, v11

    mul-float/2addr v11, v9

    invoke-direct {v8, v4, v3, v2, v11}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Hit;-><init>(FFLcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Marker;F)V

    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 251
    move v12, v6

    const/4 v8, -0x1

    const/4 v11, 0x0

    goto/16 :goto_0

    .line 244
    :cond_e
    const/16 v6, 0xff

    move v12, v6

    const/4 v8, -0x1

    const/4 v11, 0x0

    goto/16 :goto_0

    .line 252
    :cond_f
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;

    iget-boolean v1, v1, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;->live:Z

    const/high16 v8, 0x40e00000    # 7.0f

    if-eqz v1, :cond_10

    .line 253
    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->panX:F

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;->snapshot:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->x:I

    sub-int/2addr v2, v14

    add-int/lit8 v2, v2, 0x8

    int-to-float v2, v2

    mul-float/2addr v2, v9

    add-float/2addr v1, v2

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->panY:F

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;->snapshot:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->y:I

    sub-int v3, v3, v16

    add-int/lit8 v3, v3, 0x8

    int-to-float v3, v3

    mul-float/2addr v3, v9

    add-float/2addr v2, v3

    .line 254
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v4, -0x1000000

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    invoke-direct {v0, v8}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->dp(F)F

    move-result v3

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 255
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->paint:Landroid/graphics/Paint;

    const v4, -0x98007d

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v3, 0x40a00000    # 5.0f

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->dp(F)F

    move-result v3

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 257
    :cond_10
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->paint:Landroid/graphics/Paint;

    const v2, -0xfdf8ef

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->mapBottom()F

    move-result v3

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->getWidth()I

    move-result v1

    int-to-float v4, v1

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->getHeight()I

    move-result v1

    int-to-float v5, v1

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 258
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x41400000    # 12.0f

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->dp(F)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 259
    const-string v1, "Live actors"

    const-string v2, "Items / puzzles"

    const-string v3, "All actors"

    const-string v4, "NPCs"

    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->filter:I

    aget-object v1, v1, v2

    const-string v2, "Follow / Refresh"

    const-string v3, "Maps"

    filled-new-array {v3, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    .line 260
    const/4 v11, 0x0

    :goto_6
    const/high16 v2, 0x41200000    # 10.0f

    if-ge v11, v13, :cond_11

    aget-object v3, v1, v11

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->getWidth()I

    move-result v4

    mul-int/2addr v4, v11

    int-to-float v4, v4

    const/high16 v5, 0x40400000    # 3.0f

    div-float/2addr v4, v5

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->dp(F)F

    move-result v2

    add-float/2addr v4, v2

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/high16 v5, 0x41b80000    # 23.0f

    invoke-direct {v0, v5}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->dp(F)F

    move-result v5

    sub-float/2addr v2, v5

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v3, v4, v2, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    add-int/lit8 v11, v11, 0x1

    goto :goto_6

    .line 261
    :cond_11
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->paint:Landroid/graphics/Paint;

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->dp(F)F

    move-result v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->paint:Landroid/graphics/Paint;

    const v3, -0x483b2b

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 262
    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->dp(F)F

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->getHeight()I

    move-result v3

    int-to-float v3, v3

    invoke-direct {v0, v8}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->dp(F)F

    move-result v4

    sub-float/2addr v3, v4

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->paint:Landroid/graphics/Paint;

    const-string v5, "Filled: live   Ring: spawn   Faded: last seen"

    invoke-virtual {v7, v5, v1, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 263
    iget-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->embedded:Z

    if-nez v1, :cond_12

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->paint:Landroid/graphics/Paint;

    const/4 v3, -0x1

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->paint:Landroid/graphics/Paint;

    const/high16 v3, 0x41500000    # 13.0f

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->dp(F)F

    move-result v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;->key:Ljava/lang/String;

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->title(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "  Riddle "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->current:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView$Update;->snapshot:Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpState$Snapshot;->riddle:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->dp(F)F

    move-result v2

    const/high16 v3, 0x41a80000    # 21.0f

    invoke-direct {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->dp(F)F

    move-result v3

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->paint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 264
    :cond_12
    invoke-direct/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->drawItemPopup(Landroid/graphics/Canvas;)V

    .line 265
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 222
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->center()V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->pinch:Landroid/view/ScaleGestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->gestures:Landroid/view/GestureDetector;

    invoke-virtual {v0, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    const/4 p1, 0x1

    return p1
.end method

.method public setHudEmbedded(Z)V
    .locals 0

    .line 336
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->embedded:Z

    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/zeldaalttp/AlttpTrackingView;->invalidate()V

    return-void
.end method
