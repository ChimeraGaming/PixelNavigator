.class public final Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview;
.super Ljava/lang/Object;
.source "GenericMapItemPreview.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;,
        Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$Target;
    }
.end annotation


# static fields
.field private static final states:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/view/View;",
            "Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 23
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview;->states:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static draw(Landroid/view/View;Landroid/graphics/Canvas;)V
    .locals 8

    .line 216
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview;->states:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;

    .line 217
    if-eqz v0, :cond_1

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->label:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_1

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iget-wide v3, v0, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->expires:J

    cmp-long v1, v1, v3

    if-ltz v1, :cond_0

    goto :goto_0

    .line 218
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    .line 219
    const/high16 v1, 0x40800000    # 4.0f

    mul-float/2addr p0, v1

    const v1, 0x40133333    # 2.3f

    div-float/2addr p0, v1

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    int-to-float v1, v1

    const v2, 0x3f59999a    # 0.85f

    mul-float/2addr v1, v2

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->label:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-static {p0, v1}, Ljava/lang/Math;->min(FF)F

    move-result p0

    .line 220
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->label:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, p0

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->label:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, p0

    .line 221
    new-instance p0, Landroid/graphics/Paint;

    invoke-direct {p0}, Landroid/graphics/Paint;-><init>()V

    .line 222
    const/4 v3, 0x0

    invoke-virtual {p0, v3}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 223
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->label:Landroid/graphics/Bitmap;

    new-instance v4, Landroid/graphics/RectF;

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v5}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v1, v6

    sub-float/2addr v5, v1

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->bounds:Landroid/graphics/Rect;

    .line 224
    invoke-virtual {v7}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v7

    div-float/2addr v2, v6

    sub-float/2addr v7, v2

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v6}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v6

    add-float/2addr v6, v1

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->bounds:Landroid/graphics/Rect;

    .line 225
    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v0

    add-float/2addr v0, v2

    invoke-direct {v4, v5, v7, v6, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 223
    const/4 v0, 0x0

    invoke-virtual {p1, v3, v0, v4, p0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 226
    return-void

    .line 217
    :cond_1
    :goto_0
    return-void
.end method

.method private static gameId(Landroid/view/View;Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;)Ljava/lang/String;
    .locals 4

    .line 134
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->gameId:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object p0, p1, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->gameId:Ljava/lang/String;

    return-object p0

    .line 136
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "config"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 137
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 138
    invoke-virtual {v0, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 139
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getGameId"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, p1, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->gameId:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 142
    goto :goto_0

    .line 140
    :catch_0
    move-exception p0

    .line 141
    const-string p0, ""

    iput-object p0, p1, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->gameId:Ljava/lang/String;

    .line 143
    :goto_0
    iget-object p0, p1, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->gameId:Ljava/lang/String;

    return-object p0
.end method

.method private static icon(Landroid/view/View;Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;Ljava/lang/String;I)Landroid/graphics/Bitmap;
    .locals 8

    .line 151
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview;->isTreJohto(Landroid/view/View;Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;)Z

    move-result v0

    const-string v1, ".png"

    const/4 v2, 0x0

    if-eqz v0, :cond_4

    .line 152
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "tre:"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 153
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->icons:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 154
    nop

    .line 155
    if-ltz p3, :cond_2

    .line 156
    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "games/pokemon_team_rocket_edition_dragonsden/hud/native/items/"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p0, p3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonBundleInput;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 158
    :try_start_1
    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 159
    if-eqz p0, :cond_0

    :try_start_2
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 161
    :cond_0
    goto :goto_1

    .line 156
    :catchall_0
    move-exception p3

    if-eqz p0, :cond_1

    :try_start_3
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    :try_start_4
    invoke-virtual {p3, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw p3
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 159
    :catch_0
    move-exception p0

    .line 163
    :cond_2
    :goto_1
    iget-object p0, p1, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->icons:Ljava/util/Map;

    invoke-interface {p0, p2, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 165
    :cond_3
    iget-object p0, p1, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->icons:Ljava/util/Map;

    invoke-interface {p0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/graphics/Bitmap;

    return-object p0

    .line 167
    :cond_4
    if-lez p3, :cond_8

    const-string v0, "pokemon_lazarus"

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview;->gameId(Landroid/view/View;Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 168
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "lazarus:"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 169
    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->icons:Ljava/util/Map;

    invoke-interface {v3, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    .line 170
    nop

    .line 171
    :try_start_5
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "games/pokemon_lazarus/hud/native/items/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {v3, p3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonBundleInput;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p3
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2

    .line 173
    :try_start_6
    invoke-static {p3}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 174
    if-eqz p3, :cond_5

    :try_start_7
    invoke-virtual {p3}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_1

    goto :goto_2

    :catch_1
    move-exception p3

    goto :goto_4

    .line 176
    :cond_5
    :goto_2
    goto :goto_4

    .line 171
    :catchall_2
    move-exception v3

    if-eqz p3, :cond_6

    :try_start_8
    invoke-virtual {p3}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception p3

    :try_start_9
    invoke-virtual {v3, p3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6
    :goto_3
    throw v3
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_2

    .line 174
    :catch_2
    move-exception p3

    move-object v3, v2

    .line 177
    :goto_4
    iget-object p3, p1, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->icons:Ljava/util/Map;

    invoke-interface {p3, v0, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 179
    :cond_7
    iget-object p3, p1, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->icons:Ljava/util/Map;

    invoke-interface {p3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/graphics/Bitmap;

    .line 180
    if-eqz p3, :cond_8

    return-object p3

    .line 182
    :cond_8
    invoke-static {p2}, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 183
    iget-object p3, p1, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->icons:Ljava/util/Map;

    invoke-interface {p3, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_9

    iget-object p0, p1, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->icons:Ljava/util/Map;

    invoke-interface {p0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/graphics/Bitmap;

    return-object p0

    .line 185
    :cond_9
    :try_start_a
    iget-object p3, p1, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->iconIds:Ljava/util/Map;

    if-nez p3, :cond_e

    .line 186
    new-instance p3, Ljava/util/HashMap;

    invoke-direct {p3}, Ljava/util/HashMap;-><init>()V

    iput-object p3, p1, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->iconIds:Ljava/util/Map;

    .line 187
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p3

    const-string v0, "games/pokemon_unbound/hud/native/native.json"

    invoke-static {p3, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonBundleInput;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p3
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_3

    .line 188
    :try_start_b
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 189
    const/16 v3, 0x1000

    new-array v3, v3, [B

    .line 190
    :goto_5
    invoke-virtual {p3, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_a

    const/4 v5, 0x0

    invoke-virtual {v0, v3, v5, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_5

    .line 191
    :cond_a
    new-instance v3, Lorg/json/JSONObject;

    new-instance v4, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    const-string v5, "UTF-8"

    invoke-direct {v4, v0, v5}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v3, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v0, "items"

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 192
    invoke-virtual {v0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v3

    .line 193
    :goto_6
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_c

    .line 194
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 195
    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    const-string v6, "name"

    const-string v7, ""

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 196
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_b

    iget-object v6, p1, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->iconIds:Ljava/util/Map;

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v6, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    .line 197
    :cond_b
    goto :goto_6

    .line 198
    :cond_c
    if-eqz p3, :cond_e

    :try_start_c
    invoke-virtual {p3}, Ljava/io/InputStream;->close()V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_3

    goto :goto_8

    .line 187
    :catchall_4
    move-exception p0

    if-eqz p3, :cond_d

    :try_start_d
    invoke-virtual {p3}, Ljava/io/InputStream;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_5

    goto :goto_7

    :catchall_5
    move-exception p3

    :try_start_e
    invoke-virtual {p0, p3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_d
    :goto_7
    throw p0

    .line 200
    :cond_e
    :goto_8
    iget-object p3, p1, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->iconIds:Ljava/util/Map;

    invoke-interface {p3, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    .line 201
    if-eqz p3, :cond_11

    .line 202
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "games/pokemon_unbound/hud/native/items/"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {p0, p3}, Lcom/chimeragaming/pixelnavigator/ui/PokemonBundleInput;->open(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_3

    .line 203
    :try_start_f
    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object p3

    .line 204
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->icons:Ljava/util/Map;

    invoke-interface {v0, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_6

    .line 205
    nop

    .line 206
    if-eqz p0, :cond_f

    :try_start_10
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_3

    .line 205
    :cond_f
    return-object p3

    .line 202
    :catchall_6
    move-exception p3

    if-eqz p0, :cond_10

    :try_start_11
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_7

    goto :goto_9

    :catchall_7
    move-exception p0

    :try_start_12
    invoke-virtual {p3, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_10
    :goto_9
    throw p3
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_3

    .line 210
    :cond_11
    goto :goto_a

    .line 208
    :catch_3
    move-exception p0

    .line 211
    :goto_a
    iget-object p0, p1, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->icons:Ljava/util/Map;

    invoke-interface {p0, p2, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 212
    return-object v2
.end method

.method private static isTreJohto(Landroid/view/View;Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;)Z
    .locals 1

    .line 147
    const-string v0, "pokemon_team_rocket_edition_dragonsden"

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview;->gameId(Landroid/view/View;Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static key(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 132
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "[^a-z0-9]"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static setting(Landroid/view/View;Ljava/lang/String;)Z
    .locals 7

    .line 83
    const/4 v0, 0x1

    :try_start_0
    const-string v1, "com.chimeragaming.pixelnavigator.PixelNavigatorSettings"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 84
    const-string v2, "INSTANCE"

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    .line 85
    const-string v3, "boolean"

    const-class v4, Landroid/content/Context;

    const-class v5, Ljava/lang/String;

    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v4, v5, v6}, [Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 86
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    filled-new-array {p0, p1, v3}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v1, v2, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    .line 85
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 87
    :catch_0
    move-exception p0

    .line 88
    return v0
.end method

.method public static touch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 10

    .line 93
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview;->states:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;

    .line 94
    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 95
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    .line 96
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    .line 97
    const/4 v4, 0x0

    const/4 v5, 0x1

    if-nez v2, :cond_4

    .line 98
    iput-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->pressed:Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$Target;

    .line 99
    nop

    .line 100
    iget-object p0, v0, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->targets:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const v2, 0x7f7fffff    # Float.MAX_VALUE

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$Target;

    .line 101
    iget v6, v4, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$Target;->x:F

    sub-float v6, v3, v6

    float-to-double v6, v6

    iget v8, v4, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$Target;->y:F

    sub-float v8, p1, v8

    float-to-double v8, v8

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v6

    double-to-float v6, v6

    .line 102
    iget v7, v4, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$Target;->radius:F

    cmpg-float v7, v6, v7

    if-gtz v7, :cond_1

    cmpg-float v7, v6, v2

    if-gez v7, :cond_1

    iput-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->pressed:Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$Target;

    move v2, v6

    .line 103
    :cond_1
    goto :goto_0

    .line 104
    :cond_2
    iput v3, v0, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->downX:F

    iput p1, v0, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->downY:F

    iput-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->moved:Z

    .line 105
    iget-object p0, v0, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->pressed:Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$Target;

    if-eqz p0, :cond_3

    move v1, v5

    :cond_3
    return v1

    .line 107
    :cond_4
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->pressed:Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$Target;

    if-nez v6, :cond_5

    return v1

    .line 108
    :cond_5
    const/4 v6, 0x2

    if-ne v2, v6, :cond_7

    .line 109
    iget v1, v0, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->downX:F

    sub-float/2addr v3, v1

    float-to-double v1, v3

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->downY:F

    sub-float/2addr p1, v3

    float-to-double v3, p1

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p0

    int-to-double p0, p0

    cmpl-double p0, v1, p0

    if-lez p0, :cond_6

    iput-boolean v5, v0, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->moved:Z

    .line 110
    :cond_6
    return v5

    .line 112
    :cond_7
    if-ne v2, v5, :cond_b

    .line 113
    iget-boolean p1, v0, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->moved:Z

    if-nez p1, :cond_a

    .line 114
    iget-object p1, v0, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->pressed:Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$Target;

    iput-object p1, v0, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->shown:Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$Target;

    .line 115
    iget-object p1, v0, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->shown:Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$Target;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$Target;->name:Ljava/lang/String;

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->shown:Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$Target;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$Target;->itemId:I

    invoke-static {p0, v0, p1, v2}, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview;->icon(Landroid/view/View;Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 116
    if-nez p1, :cond_9

    .line 117
    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview;->isTreJohto(Landroid/view/View;Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;)Z

    move-result p1

    if-eqz p1, :cond_8

    const-string p1, "Item"

    goto :goto_1

    :cond_8
    const-string p1, "Pok\u00e9 Ball"

    .line 116
    :goto_1
    invoke-static {p0, v0, p1, v1}, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview;->icon(Landroid/view/View;Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 118
    :cond_9
    :try_start_0
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->shown:Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$Target;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$Target;->name:Ljava/lang/String;

    invoke-static {p0, v1, p1}, Lcom/chimeragaming/pixelnavigator/ui/MapItemTapLabels;->nativeLabel(Landroid/view/View;Ljava/lang/String;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, v0, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->label:Landroid/graphics/Bitmap;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 119
    goto :goto_2

    :catch_0
    move-exception p1

    iput-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->label:Landroid/graphics/Bitmap;

    .line 120
    :goto_2
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    const-wide/16 v6, 0x7d0

    add-long/2addr v1, v6

    iput-wide v1, v0, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->expires:J

    .line 121
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    .line 122
    invoke-virtual {p0, v6, v7}, Landroid/view/View;->postInvalidateDelayed(J)V

    .line 123
    invoke-virtual {p0}, Landroid/view/View;->performClick()Z

    .line 125
    :cond_a
    iput-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->pressed:Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$Target;

    .line 126
    return v5

    .line 128
    :cond_b
    iput-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->pressed:Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$Target;

    .line 129
    const/4 p0, 0x3

    if-ne v2, p0, :cond_c

    move v1, v5

    :cond_c
    return v1
.end method

.method public static update(Landroid/view/View;Landroid/graphics/Canvas;Ljava/util/List;FFF)V
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Landroid/graphics/Canvas;",
            "Ljava/util/List<",
            "*>;FFF)V"
        }
    .end annotation

    .line 47
    move-object/from16 v0, p0

    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview;->states:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;

    .line 48
    const/4 v2, 0x0

    if-nez v1, :cond_0

    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;

    invoke-direct {v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;-><init>(Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$1;)V

    sget-object v3, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview;->states:Ljava/util/Map;

    invoke-interface {v3, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 49
    :cond_0
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->targets:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->clear()V

    .line 50
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->bounds:Landroid/graphics/Rect;

    move-object/from16 v4, p1

    invoke-virtual {v4, v3}, Landroid/graphics/Canvas;->getClipBounds(Landroid/graphics/Rect;)Z

    .line 51
    if-nez p2, :cond_1

    return-void

    .line 52
    :cond_1
    const-string v3, "show_pickup_items"

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview;->setting(Landroid/view/View;Ljava/lang/String;)Z

    move-result v3

    .line 53
    const-string v4, "show_hidden_items"

    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview;->setting(Landroid/view/View;Ljava/lang/String;)Z

    move-result v4

    .line 54
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v5, 0x41400000    # 12.0f

    mul-float/2addr v0, v5

    const/high16 v5, 0x41000000    # 8.0f

    mul-float v5, v5, p5

    invoke-static {v0, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 55
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :cond_2
    :goto_0
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v6, 0x0

    if-eqz v0, :cond_8

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 57
    :try_start_0
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v7

    .line 58
    const-string v8, "getKind"

    new-array v9, v6, [Ljava/lang/Class;

    invoke-virtual {v7, v8, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v8

    new-array v9, v6, [Ljava/lang/Object;

    invoke-virtual {v8, v0, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 59
    if-eqz v3, :cond_3

    const-string v9, "pickup"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_4

    :cond_3
    if-eqz v4, :cond_2

    const-string v9, "hidden"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_4

    goto :goto_0

    .line 60
    :cond_4
    const-string v8, "getName"

    new-array v9, v6, [Ljava/lang/Class;

    invoke-virtual {v7, v8, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v8

    new-array v9, v6, [Ljava/lang/Object;

    invoke-virtual {v8, v0, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 61
    const-string v9, "getItemId"

    new-array v10, v6, [Ljava/lang/Class;

    invoke-virtual {v7, v9, v10}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v9

    new-array v10, v6, [Ljava/lang/Object;

    invoke-virtual {v9, v0, v10}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v11

    .line 62
    if-eqz v8, :cond_5

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_5

    const v9, 0x800d

    if-eq v11, v9, :cond_5

    const-string v9, "Item [0-9]+"

    invoke-virtual {v8, v9}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_6

    :cond_5
    const-string v8, "Item"

    .line 63
    :cond_6
    const-string v9, "getX"

    new-array v10, v6, [Ljava/lang/Class;

    invoke-virtual {v7, v9, v10}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v9

    new-array v10, v6, [Ljava/lang/Object;

    invoke-virtual {v9, v0, v10}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->intValue()I

    move-result v9

    .line 64
    const-string v10, "getY"

    new-array v13, v6, [Ljava/lang/Class;

    invoke-virtual {v7, v10, v13}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    new-array v6, v6, [Ljava/lang/Object;

    invoke-virtual {v7, v0, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    .line 65
    int-to-float v6, v9

    const/high16 v7, 0x3f000000    # 0.5f

    add-float/2addr v6, v7

    const/high16 v9, 0x41800000    # 16.0f

    mul-float/2addr v6, v9

    mul-float v6, v6, p5

    add-float v10, p3, v6

    .line 66
    int-to-float v0, v0

    add-float/2addr v0, v7

    mul-float/2addr v0, v9

    mul-float v0, v0, p5

    add-float v0, p4, v0

    .line 67
    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->bounds:Landroid/graphics/Rect;

    float-to-int v7, v10

    float-to-int v9, v0

    invoke-virtual {v6, v7, v9}, Landroid/graphics/Rect;->contains(II)Z

    move-result v6

    if-eqz v6, :cond_7

    iget-object v13, v1, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->targets:Ljava/util/List;

    new-instance v14, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$Target;

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v15

    move-object v6, v14

    move v7, v10

    move v8, v0

    move v9, v5

    move-object v10, v15

    invoke-direct/range {v6 .. v11}, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$Target;-><init>(FFFLjava/lang/String;I)V

    invoke-interface {v13, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 70
    :cond_7
    goto :goto_1

    .line 68
    :catch_0
    move-exception v0

    .line 71
    :goto_1
    goto/16 :goto_0

    .line 72
    :cond_8
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->shown:Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$Target;

    if-eqz v0, :cond_b

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->targets:Ljava/util/List;

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->shown:Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$Target;

    invoke-interface {v0, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    .line 73
    nop

    .line 74
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->targets:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$Target;

    .line 75
    iget-object v4, v3, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$Target;->name:Ljava/lang/String;

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->shown:Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$Target;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$Target;->name:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_9

    iget v4, v3, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$Target;->x:F

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->shown:Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$Target;

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$Target;->x:F

    sub-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const/high16 v5, 0x3f800000    # 1.0f

    cmpg-float v4, v4, v5

    if-gez v4, :cond_9

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$Target;->y:F

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->shown:Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$Target;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$Target;->y:F

    sub-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    cmpg-float v3, v3, v5

    if-gez v3, :cond_9

    const/4 v6, 0x1

    goto :goto_3

    .line 76
    :cond_9
    goto :goto_2

    .line 77
    :cond_a
    :goto_3
    if-nez v6, :cond_b

    iput-object v2, v1, Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$State;->shown:Lcom/chimeragaming/pixelnavigator/ui/GenericMapItemPreview$Target;

    .line 79
    :cond_b
    return-void
.end method
