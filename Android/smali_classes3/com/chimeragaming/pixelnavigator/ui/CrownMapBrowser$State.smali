.class final Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;
.super Ljava/lang/Object;
.source "CrownMapBrowser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "State"
.end annotation


# instance fields
.field baseline:Ljava/lang/String;

.field captured:Z

.field current:Ljava/lang/String;

.field down:Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Target;

.field downX:F

.field downY:F

.field generation:I

.field itemExpires:J

.field itemId:I

.field itemLabel:Landroid/graphics/Bitmap;

.field itemName:Ljava/lang/String;

.field lastX:F

.field lastY:F

.field final maps:Lorg/json/JSONObject;

.field moved:Z

.field final objectLayers:Lorg/json/JSONObject;

.field panX:F

.field panY:F

.field picture:Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Picture;

.field returnMap:Ljava/lang/String;

.field span:F

.field final targets:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$Target;",
            ">;"
        }
    .end annotation
.end field

.field final viewport:Landroid/graphics/RectF;

.field zoom:F


# direct methods
.method constructor <init>(Landroid/view/View;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->targets:Ljava/util/List;

    .line 45
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->viewport:Landroid/graphics/RectF;

    .line 48
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->zoom:F

    .line 51
    new-instance v0, Lorg/json/JSONObject;

    new-instance v1, Ljava/lang/String;

    const-string v2, "catalog/map_exits.json"

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser;->access$000(Landroid/view/View;Ljava/lang/String;)[B

    move-result-object p1

    const-string v2, "UTF-8"

    invoke-direct {v1, p1, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "maps"

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->maps:Lorg/json/JSONObject;

    .line 52
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownMapBrowser$State;->objectLayers:Lorg/json/JSONObject;

    .line 53
    return-void
.end method
