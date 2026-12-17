.class final Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;
.super Ljava/lang/Object;
.source "PrecursorTransition.java"


# static fields
.field static final NONE:[Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;


# instance fields
.field art:Landroid/graphics/Bitmap;

.field private final maxX:F

.field private final maxY:F

.field private final maxZ:F

.field private final minX:F

.field private final minY:F

.field private final minZ:F

.field final name:Ljava/lang/String;

.field final placement:Landroid/graphics/Rect;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 9
    const/4 v0, 0x0

    new-array v0, v0, [Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;->NONE:[Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;

    return-void
.end method

.method constructor <init>(Lorg/json/JSONObject;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    const-string v0, "name"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;->name:Ljava/lang/String;

    .line 18
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;->name:Ljava/lang/String;

    const-string v1, "[a-z0-9]+--[a-z0-9]+"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 19
    const-string v0, "bounds"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 20
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v2

    double-to-float v2, v2

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;->minX:F

    .line 21
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v3

    double-to-float v3, v3

    iput v3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;->minZ:F

    .line 22
    const/4 v3, 0x2

    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v4

    double-to-float v4, v4

    iput v4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;->minY:F

    .line 23
    const/4 v4, 0x3

    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v5

    double-to-float v5, v5

    iput v5, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;->maxX:F

    .line 24
    const/4 v5, 0x4

    invoke-virtual {v0, v5}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v5

    double-to-float v5, v5

    iput v5, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;->maxZ:F

    .line 25
    const/4 v5, 0x5

    invoke-virtual {v0, v5}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v5

    double-to-float v0, v5

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;->maxY:F

    .line 26
    const-string v0, "rect"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 27
    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    new-instance v0, Landroid/graphics/Rect;

    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->getInt(I)I

    move-result v1

    invoke-virtual {p1, v2}, Lorg/json/JSONArray;->getInt(I)I

    move-result v2

    invoke-virtual {p1, v3}, Lorg/json/JSONArray;->getInt(I)I

    move-result v3

    invoke-virtual {p1, v4}, Lorg/json/JSONArray;->getInt(I)I

    move-result p1

    invoke-direct {v0, v1, v2, v3, p1}, Landroid/graphics/Rect;-><init>(IIII)V

    move-object p1, v0

    :goto_0
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;->placement:Landroid/graphics/Rect;

    .line 28
    return-void

    .line 18
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Invalid transition filename"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method near(FFF)Z
    .locals 2

    .line 31
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;->minX:F

    const/high16 v1, 0x41400000    # 12.0f

    sub-float/2addr v0, v1

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;->maxX:F

    add-float/2addr v0, v1

    cmpg-float p1, p1, v0

    if-gtz p1, :cond_0

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;->minZ:F

    sub-float/2addr p1, v1

    cmpl-float p1, p3, p1

    if-ltz p1, :cond_0

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;->maxZ:F

    add-float/2addr p1, v1

    cmpg-float p1, p3, p1

    if-gtz p1, :cond_0

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;->minY:F

    const/high16 p3, 0x41800000    # 16.0f

    sub-float/2addr p1, p3

    cmpl-float p1, p2, p1

    if-ltz p1, :cond_0

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTransition;->maxY:F

    add-float/2addr p1, p3

    cmpg-float p1, p2, p1

    if-gtz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
