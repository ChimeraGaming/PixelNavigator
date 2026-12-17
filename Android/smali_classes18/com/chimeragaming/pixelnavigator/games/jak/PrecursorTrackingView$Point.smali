.class final Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;
.super Ljava/lang/Object;
.source "PrecursorTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Point"
.end annotation


# instance fields
.field final artwork:Landroid/graphics/Bitmap;

.field final bit:I

.field final blueVentBlocked:Z

.field final blueVentBlocker:I

.field final blueVentValve:Z

.field final category:I

.field final count:I

.field final event:Ljava/lang/String;

.field final id:I

.field final kind:Ljava/lang/String;

.field final label:Ljava/lang/String;

.field final orbCost:I

.field final persistentOpen:Z

.field final rewardTasks:[I

.field final task:I

.field final tint:I

.field final x:F

.field final y:F

.field final z:F


# direct methods
.method constructor <init>(Lorg/json/JSONObject;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2114
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;-><init>(Lorg/json/JSONObject;Landroid/graphics/Bitmap;)V

    .line 2115
    return-void
.end method

.method constructor <init>(Lorg/json/JSONObject;Landroid/graphics/Bitmap;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2117
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2118
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->artwork:Landroid/graphics/Bitmap;

    .line 2119
    const-string p2, "id"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p2

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->id:I

    .line 2120
    const-string p2, "category"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->kind:Ljava/lang/String;

    .line 2121
    const-string p2, "cell"

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->kind:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    const/4 v0, 0x2

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz p2, :cond_0

    move p2, v1

    goto :goto_0

    :cond_0
    const-string p2, "fly"

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->kind:Ljava/lang/String;

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    move p2, v0

    goto :goto_0

    :cond_1
    move p2, v2

    :goto_0
    const-string v3, "filter"

    invoke-virtual {p1, v3, p2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p2

    .line 2122
    const-string v3, "eco-vent"

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->kind:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    const/16 v3, 0xa

    goto :goto_1

    :cond_2
    move v3, p2

    :goto_1
    iput v3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->category:I

    .line 2123
    const-string v3, "tint"

    invoke-virtual {p1, v3, p2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p2

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->tint:I

    .line 2124
    const-string p2, "task"

    invoke-virtual {p1, p2, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p2

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->task:I

    .line 2125
    const-string p2, "bit"

    invoke-virtual {p1, p2, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p2

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->bit:I

    .line 2126
    const-string p2, "count"

    invoke-virtual {p1, p2, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p2

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->count:I

    .line 2127
    const-string p2, "blueVentBlocker"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p2

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->blueVentBlocker:I

    .line 2128
    const-string p2, "blueVentValve"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p2

    iput-boolean p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->blueVentValve:Z

    .line 2129
    const-string p2, "blueVentBlocked"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p2

    iput-boolean p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->blueVentBlocked:Z

    .line 2130
    const-string p2, "persistentOpen"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p2

    iput-boolean p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->persistentOpen:Z

    .line 2131
    const-string p2, "label"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->label:Ljava/lang/String;

    .line 2132
    const-string p2, "event"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->event:Ljava/lang/String;

    .line 2133
    const-string p2, "orbCost"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p2

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->orbCost:I

    .line 2134
    const-string p2, "rewardTasks"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p2

    .line 2135
    if-nez p2, :cond_3

    const/4 v3, 0x0

    goto :goto_2

    :cond_3
    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result v3

    new-array v3, v3, [I

    :goto_2
    iput-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->rewardTasks:[I

    .line 2136
    if-eqz p2, :cond_4

    move v3, v2

    :goto_3
    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_4

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->rewardTasks:[I

    invoke-virtual {p2, v3}, Lorg/json/JSONArray;->getInt(I)I

    move-result v5

    aput v5, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 2137
    :cond_4
    const-string p2, "position"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 2138
    invoke-virtual {p1, v2}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v2

    double-to-float p2, v2

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->x:F

    .line 2139
    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide v1

    double-to-float p2, v1

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->y:F

    .line 2140
    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->getDouble(I)D

    move-result-wide p1

    double-to-float p1, p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->z:F

    .line 2141
    return-void
.end method


# virtual methods
.method fallbackLabel()Ljava/lang/String;
    .locals 3

    .line 2144
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->kind:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, 0x1

    sparse-switch v1, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v1, "orb_crate"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto :goto_1

    :sswitch_1
    const-string v1, "cell"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_1

    :sswitch_2
    const-string v1, "fly"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v2

    goto :goto_1

    :goto_0
    const/4 v0, -0x1

    :goto_1
    packed-switch v0, :pswitch_data_0

    .line 2148
    const-string v0, "Precursor orb"

    return-object v0

    .line 2147
    :pswitch_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->count:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTrackingView$Point;->count:I

    if-ne v1, v2, :cond_1

    const-string v1, " precursor orb in crate"

    goto :goto_2

    :cond_1
    const-string v1, " precursor orbs in crate"

    :goto_2
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 2146
    :pswitch_1
    const-string v0, "Scout fly crate"

    return-object v0

    .line 2145
    :pswitch_2
    const-string v0, "Power cell"

    return-object v0

    nop

    :sswitch_data_0
    .sparse-switch
        0x18c73 -> :sswitch_2
        0x2e8962 -> :sswitch_1
        0x73d99263 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
