.class final Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;
.super Ljava/lang/Object;
.source "PrecursorTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Scene"
.end annotation


# instance fields
.field final actorArt:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$ActorArt;",
            ">;"
        }
    .end annotation
.end field

.field actorIds:[I

.field blueVentArt:[Landroid/graphics/Bitmap;

.field blueVentIds:[I

.field final cellTasks:[I

.field final collectibleFree:Z

.field final crates:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;",
            ">;"
        }
    .end annotation
.end field

.field ecoIds:[I

.field final flyMask:I

.field geyserSprite:Landroid/graphics/Bitmap;

.field greenVentArt:[Landroid/graphics/Bitmap;

.field final height:I

.field final id:Ljava/lang/String;

.field final image:Ljava/lang/String;

.field lamps:[F

.field liquidOverlay:Landroid/graphics/Rect;

.field oceanColor:I

.field final orbSources:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;",
            ">;"
        }
    .end annotation
.end field

.field final orbTotal:I

.field final originX:F

.field final originZ:F

.field playerSprite:Landroid/graphics/Bitmap;

.field final points:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;",
            ">;"
        }
    .end annotation
.end field

.field final region:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Region;

.field final regionIndex:I

.field rewardActors:[[I

.field final scaleX:F

.field final scaleZ:F

.field structureOverlay:Landroid/graphics/Rect;

.field final terrain:Ljava/lang/String;

.field transitionArt:Landroid/graphics/Bitmap;

.field transitionOverlay:Landroid/graphics/Rect;

.field transitionRoutes:[Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;

.field warpGate:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$WarpGate;

.field waterfalls:[Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Waterfall;

.field final wholeRegion:Z

.field final width:I


# direct methods
.method constructor <init>(Lorg/json/JSONObject;[Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Region;Lorg/json/JSONObject;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1949
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1927
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;->NONE:[Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->transitionRoutes:[Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;

    .line 1932
    const/4 v0, 0x0

    new-array v1, v0, [Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Waterfall;

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->waterfalls:[Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Waterfall;

    .line 1933
    new-array v1, v0, [[I

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->rewardActors:[[I

    .line 1934
    new-array v1, v0, [I

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->blueVentIds:[I

    .line 1940
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->orbSources:Ljava/util/ArrayList;

    .line 1941
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->actorArt:Ljava/util/Map;

    .line 1942
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->crates:Ljava/util/List;

    .line 1943
    new-array v1, v0, [I

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->actorIds:[I

    new-array v1, v0, [I

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->ecoIds:[I

    .line 1950
    const-string v1, "id"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->id:Ljava/lang/String;

    .line 1951
    const-string v1, "image"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->image:Ljava/lang/String;

    .line 1952
    const-string v1, "terrain"

    const-string v2, ""

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->terrain:Ljava/lang/String;

    .line 1953
    const-string v1, "width"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->width:I

    .line 1954
    const-string v1, "height"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->height:I

    .line 1955
    const-string v1, "region"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->regionIndex:I

    .line 1956
    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->regionIndex:I

    aget-object p2, p2, v1

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->region:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Region;

    .line 1957
    const-string p2, "worldToPixel"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    .line 1958
    const-string v1, "originX"

    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v1

    double-to-float v1, v1

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->originX:F

    .line 1959
    const-string v1, "originZ"

    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v1

    double-to-float v1, v1

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->originZ:F

    .line 1960
    const-string v1, "pixelsPerX"

    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v1

    double-to-float v1, v1

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->scaleX:F

    .line 1961
    const-string v1, "pixelsPerZ"

    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v1

    double-to-float p2, v1

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->scaleZ:F

    .line 1962
    const-string p2, "points"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 1963
    new-instance p2, Ljava/util/ArrayList;

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    invoke-direct {p2, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->points:Ljava/util/ArrayList;

    .line 1964
    nop

    .line 1965
    move p2, v0

    move v1, p2

    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    const/4 v3, 0x1

    if-ge p2, v2, :cond_2

    .line 1966
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;

    invoke-virtual {p1, p2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    invoke-direct {v2, v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;-><init>(Lorg/json/JSONObject;)V

    .line 1967
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->points:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1968
    iget v4, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->category:I

    if-nez v4, :cond_0

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->orbSources:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1969
    :cond_0
    const-string v4, "fly"

    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->kind:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->task:I

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->region:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Region;

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Region;->flyTask:I

    if-ne v4, v5, :cond_1

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->bit:I

    if-ltz v4, :cond_1

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->bit:I

    const/4 v5, 0x7

    if-ge v4, v5, :cond_1

    .line 1970
    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->bit:I

    shl-int v2, v3, v2

    or-int/2addr v1, v2

    .line 1965
    :cond_1
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 1972
    :cond_2
    const-string p1, "finalboss"

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->id:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->collectibleFree:Z

    .line 1973
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->id:Ljava/lang/String;

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->region:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Region;

    iget-object p2, p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Region;->cells:[I

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->localCellTasks(Ljava/lang/String;[I)[I

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->cellTasks:[I

    .line 1974
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->cellTasks:[I

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->region:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Region;

    iget-object p2, p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Region;->cells:[I

    if-ne p1, p2, :cond_3

    move p1, v3

    goto :goto_1

    :cond_3
    move p1, v0

    :goto_1
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->wholeRegion:Z

    .line 1975
    const-string p1, "total"

    invoke-virtual {p3, p1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->orbTotal:I

    .line 1976
    const-string p1, "sources"

    invoke-virtual {p3, p1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 1977
    nop

    :goto_2
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result p2

    if-ge v0, p2, :cond_5

    .line 1978
    new-instance p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;

    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object p3

    invoke-direct {p2, p3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;-><init>(Lorg/json/JSONObject;)V

    .line 1979
    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->orbSources:Ljava/util/ArrayList;

    invoke-virtual {p3, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1980
    const-string p3, "orb-cache-top"

    iget-object v2, p2, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->kind:Ljava/lang/String;

    invoke-virtual {p3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_4

    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->points:Ljava/util/ArrayList;

    invoke-virtual {p3, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1977
    :cond_4
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 1982
    :cond_5
    const-string p1, "sunken"

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->id:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    .line 1984
    or-int/lit8 v1, v1, 0x3

    .line 1986
    :cond_6
    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->wholeRegion:Z

    if-eqz p1, :cond_7

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->region:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Region;

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Region;->flies:I

    shl-int p1, v3, p1

    add-int/lit8 v1, p1, -0x1

    :cond_7
    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->flyMask:I

    .line 1987
    return-void
.end method

.method private static localCellTasks(Ljava/lang/String;[I)[I
    .locals 3

    .line 1992
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x6

    sparse-switch v0, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v0, "darkcave"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x4

    goto :goto_1

    :sswitch_1
    const-string v0, "maincave"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x5

    goto :goto_1

    :sswitch_2
    const-string v0, "robocave"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v2

    goto :goto_1

    :sswitch_3
    const-string v0, "sunken"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v1

    goto :goto_1

    :sswitch_4
    const-string v0, "jungle"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    goto :goto_1

    :sswitch_5
    const-string v0, "jungleb"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_1

    :sswitch_6
    const-string v0, "sunkenb"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x3

    goto :goto_1

    :goto_0
    const/4 p0, -0x1

    :goto_1
    packed-switch p0, :pswitch_data_0

    .line 2000
    return-object p1

    .line 1999
    :pswitch_0
    const/16 p0, 0x52

    const/16 p1, 0x53

    const/16 v0, 0x51

    filled-new-array {v0, p0, p1}, [I

    move-result-object p0

    return-object p0

    .line 1998
    :pswitch_1
    const/16 p0, 0x4e

    const/16 p1, 0x54

    filled-new-array {p0, p1}, [I

    move-result-object p0

    return-object p0

    .line 1997
    :pswitch_2
    const/16 p0, 0x50

    filled-new-array {p0}, [I

    move-result-object p0

    return-object p0

    .line 1996
    :pswitch_3
    const/16 p0, 0x2e

    filled-new-array {p0}, [I

    move-result-object p0

    return-object p0

    .line 1995
    :pswitch_4
    new-array p0, v2, [I

    fill-array-data p0, :array_0

    return-object p0

    .line 1994
    :pswitch_5
    filled-new-array {v1, v2}, [I

    move-result-object p0

    return-object p0

    .line 1993
    :pswitch_6
    new-array p0, v2, [I

    fill-array-data p0, :array_1

    return-object p0

    :sswitch_data_0
    .sparse-switch
        -0x6eac1b26 -> :sswitch_6
        -0x4ac5e8bb -> :sswitch_5
        -0x4479ff43 -> :sswitch_4
        -0x351e5378 -> :sswitch_3
        -0x2060ba29 -> :sswitch_2
        -0x7a033a -> :sswitch_1
        0x67ccc003 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :array_0
    .array-data 4
        0x2f
        0x2d
        0x30
        0x2c
        0x32
        0x33
    .end array-data

    :array_1
    .array-data 4
        0x3
        0x4
        0x5
        0x8
        0x9
        0x7
    .end array-data
.end method


# virtual methods
.method px(F)F
    .locals 1

    .line 2004
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->originX:F

    sub-float/2addr p1, v0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->scaleX:F

    mul-float/2addr p1, v0

    return p1
.end method

.method pz(F)F
    .locals 1

    .line 2005
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->originZ:F

    sub-float/2addr p1, v0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Scene;->scaleZ:F

    mul-float/2addr p1, v0

    return p1
.end method
