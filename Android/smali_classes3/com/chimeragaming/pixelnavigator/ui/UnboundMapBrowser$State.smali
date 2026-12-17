.class final Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;
.super Ljava/lang/Object;
.source "UnboundMapBrowser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "State"
.end annotation


# instance fields
.field baseline:Ljava/lang/String;

.field captured:Z

.field volatile caveProgress:I

.field current:Ljava/lang/String;

.field down:Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$Target;

.field downX:F

.field downY:F

.field generation:I

.field itemGesture:Z

.field lastX:F

.field lastY:F

.field live:Ljava/lang/Object;

.field maps:Lorg/json/JSONObject;

.field moved:Z

.field panX:F

.field panY:F

.field passage:Landroid/graphics/Bitmap;

.field passageLoaded:Z

.field preview:Ljava/lang/Object;

.field returnMap:Ljava/lang/String;

.field span:F

.field final targets:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$Target;",
            ">;"
        }
    .end annotation
.end field

.field final viewport:Landroid/graphics/RectF;

.field zoom:F


# direct methods
.method constructor <init>(Landroid/view/View;)V
    .locals 5

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    const/4 v0, -0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->caveProgress:I

    .line 23
    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->zoom:F

    .line 24
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->targets:Ljava/util/List;

    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->viewport:Landroid/graphics/RectF;

    .line 26
    :try_start_0
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    const-string v1, "games/pokemon_unbound/catalog/map_exits.json"

    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/ui/PokemonBundleInput;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 27
    :try_start_1
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v2, 0x2000

    new-array v2, v2, [B

    :goto_0
    invoke-virtual {p1, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-eq v3, v0, :cond_0

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 28
    :cond_0
    new-instance v0, Lorg/json/JSONObject;

    new-instance v2, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    const-string v3, "UTF-8"

    invoke-direct {v2, v1, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v0, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v1, "maps"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->maps:Lorg/json/JSONObject;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 29
    if-eqz p1, :cond_2

    :try_start_2
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_2

    .line 26
    :catchall_0
    move-exception v0

    if-eqz p1, :cond_1

    :try_start_3
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_1
    throw v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 29
    :catch_0
    move-exception p1

    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UnboundMapBrowser$State;->maps:Lorg/json/JSONObject;

    .line 30
    :cond_2
    :goto_2
    return-void
.end method
