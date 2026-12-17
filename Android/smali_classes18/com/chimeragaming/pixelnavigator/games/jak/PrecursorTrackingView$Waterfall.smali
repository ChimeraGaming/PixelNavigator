.class final Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Waterfall;
.super Ljava/lang/Object;
.source "PrecursorTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Waterfall"
.end annotation


# instance fields
.field final bottom:[F

.field final mist:Landroid/graphics/Bitmap;

.field final stream:Landroid/graphics/Bitmap;

.field final top:[F

.field final width:F


# direct methods
.method constructor <init>(Lorg/json/JSONObject;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2072
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2073
    const-string v0, "top"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Waterfall;->worldPoint(Lorg/json/JSONArray;)[F

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Waterfall;->top:[F

    .line 2074
    const-string v0, "bottom"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Waterfall;->worldPoint(Lorg/json/JSONArray;)[F

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Waterfall;->bottom:[F

    .line 2075
    const-string v0, "width"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v0

    double-to-float p1, v0

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Waterfall;->width:F

    .line 2076
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Waterfall;->stream:Landroid/graphics/Bitmap;

    .line 2077
    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Waterfall;->mist:Landroid/graphics/Bitmap;

    .line 2078
    return-void
.end method

.method private static worldPoint(Lorg/json/JSONArray;)[F
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2081
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v1

    double-to-float v1, v1

    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v3

    double-to-float v3, v3

    const/4 v4, 0x2

    invoke-virtual {p0, v4}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v5

    double-to-float p0, v5

    const/4 v5, 0x3

    new-array v5, v5, [F

    aput v1, v5, v0

    aput v3, v5, v2

    aput p0, v5, v4

    return-object v5
.end method
