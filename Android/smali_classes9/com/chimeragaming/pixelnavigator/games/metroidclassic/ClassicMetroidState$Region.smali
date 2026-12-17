.class public final Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;
.super Ljava/lang/Object;
.source "ClassicMetroidState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Region"
.end annotation


# instance fields
.field public final bank:I

.field public final chr:[B

.field colors:[I

.field public final doors:[I

.field final enemies:[[[I

.field final frames:[Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Frame;

.field public final health:[I

.field final images:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field final initial:[I

.field public final name:Ljava/lang/String;

.field final objects:[Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Frame;

.field final pickups:[[I

.field public final rooms:[[B


# direct methods
.method constructor <init>(Lorg/json/JSONObject;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 155
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 153
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->images:Ljava/util/Map;

    .line 156
    const-string v0, "bank"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->bank:I

    const-string v0, "name"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->name:Ljava/lang/String;

    const-string v0, "chr"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->chr:[B

    .line 157
    const-string v0, "rooms"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    new-array v2, v2, [[B

    iput-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->rooms:[[B

    .line 158
    move v2, v1

    :goto_0
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->rooms:[[B

    array-length v3, v3

    if-ge v2, v3, :cond_0

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->rooms:[[B

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v1}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v4

    aput-object v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 159
    :cond_0
    const-string v0, "health"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->numbers(Lorg/json/JSONArray;)[I

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->health:[I

    const-string v0, "doors"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->numbers(Lorg/json/JSONArray;)[I

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->doors:[I

    .line 160
    const-string v0, "frames"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->frames(Lorg/json/JSONArray;)[Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Frame;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->frames:[Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Frame;

    const-string v0, "objects"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->frames(Lorg/json/JSONArray;)[Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Frame;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->objects:[Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Frame;

    const-string v0, "initial"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->numbers(Lorg/json/JSONArray;)[I

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->initial:[I

    .line 161
    const-string v0, "enemies"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    new-array v2, v2, [[[I

    iput-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->enemies:[[[I

    :goto_1
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->enemies:[[[I

    array-length v2, v2

    if-ge v1, v2, :cond_1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->enemies:[[[I

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->getJSONArray(I)Lorg/json/JSONArray;

    move-result-object v3

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->rows(Lorg/json/JSONArray;)[[I

    move-result-object v3

    aput-object v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 162
    :cond_1
    const-string v0, "pickups"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->rows(Lorg/json/JSONArray;)[[I

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->pickups:[[I

    .line 163
    return-void
.end method

.method static frames(Lorg/json/JSONArray;)[Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Frame;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 165
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v0

    new-array v1, v0, [Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Frame;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Frame;

    const-string v5, "head"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    const-string v6, "radius"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    const-string v7, "pieces"

    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->rows(Lorg/json/JSONArray;)[[I

    move-result-object v3

    invoke-direct {v4, v5, v6, v3}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Frame;-><init>(II[[I)V

    aput-object v4, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method static numbers(Lorg/json/JSONArray;)[I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 182
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v0

    new-array v1, v0, [I

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->getInt(I)I

    move-result v3

    aput v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method static rows(Lorg/json/JSONArray;)[[I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 164
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v0

    new-array v1, v0, [[I

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->getJSONArray(I)Lorg/json/JSONArray;

    move-result-object v3

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->numbers(Lorg/json/JSONArray;)[I

    move-result-object v3

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method


# virtual methods
.method compose(Ljava/util/List;[Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Frame;IIII)V
    .locals 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Drawing;",
            ">;[",
            "Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Frame;",
            "IIII)V"
        }
    .end annotation

    .line 168
    move-object/from16 v0, p2

    move/from16 v1, p3

    move/from16 v2, p5

    move/from16 v3, p6

    if-ltz v1, :cond_7

    array-length v4, v0

    if-lt v1, v4, :cond_0

    goto/16 :goto_5

    :cond_0
    aget-object v0, v0, v1

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Frame;->head:I

    and-int/lit8 v4, v3, 0x10

    const/4 v5, 0x2

    shl-int/2addr v4, v5

    xor-int/2addr v1, v4

    .line 169
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Frame;->pieces:[[I

    array-length v7, v6

    const/4 v8, 0x0

    move v9, v8

    :goto_0
    if-ge v9, v7, :cond_6

    aget-object v10, v6, v9

    .line 170
    and-int/lit16 v11, v1, 0x80

    if-eqz v11, :cond_1

    aget v11, v10, v8

    neg-int v11, v11

    add-int/lit8 v11, v11, -0x8

    goto :goto_1

    :cond_1
    aget v11, v10, v8

    :goto_1
    and-int/lit8 v12, v1, 0x40

    const/4 v13, 0x1

    if-eqz v12, :cond_2

    aget v12, v10, v13

    neg-int v12, v12

    add-int/lit8 v12, v12, -0x8

    goto :goto_2

    :cond_2
    aget v12, v10, v13

    .line 171
    :goto_2
    const/4 v13, 0x3

    aget v14, v10, v13

    const/4 v15, 0x4

    if-ltz v14, :cond_3

    aget v14, v10, v13

    goto :goto_3

    :cond_3
    iget v14, v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Frame;->head:I

    and-int/lit16 v14, v14, 0xc0

    iget v8, v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Frame;->head:I

    shr-int/2addr v8, v15

    and-int/2addr v8, v13

    or-int/2addr v8, v14

    or-int/lit8 v14, v8, 0x20

    .line 172
    :goto_3
    and-int/lit16 v8, v3, 0x80

    if-eqz v8, :cond_5

    aget v8, v10, v13

    if-ltz v8, :cond_4

    aget v8, v10, v13

    goto :goto_4

    :cond_4
    iget v8, v0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Frame;->head:I

    :goto_4
    and-int/lit16 v8, v8, 0xc0

    or-int v14, v8, v3

    .line 173
    :cond_5
    xor-int v20, v14, v4

    .line 175
    new-instance v8, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Drawing;

    add-int v12, p4, v12

    const/4 v13, 0x5

    aget v13, v10, v13

    add-int v17, v12, v13

    add-int v12, v2, v11

    aget v13, v10, v15

    add-int v18, v12, v13

    aget v19, v10, v5

    int-to-float v12, v2

    aget v10, v10, v15

    add-int/2addr v11, v10

    int-to-float v10, v11

    const/high16 v11, 0x3f400000    # 0.75f

    mul-float/2addr v10, v11

    add-float v21, v12, v10

    move-object/from16 v16, v8

    invoke-direct/range {v16 .. v21}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Drawing;-><init>(IIIIF)V

    move-object/from16 v10, p1

    invoke-interface {v10, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 169
    add-int/lit8 v9, v9, 0x1

    const/4 v8, 0x0

    goto :goto_0

    .line 177
    :cond_6
    return-void

    .line 168
    :cond_7
    :goto_5
    return-void
.end method

.method powerup(Ljava/util/List;IIII)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Drawing;",
            ">;IIII)V"
        }
    .end annotation

    .line 179
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->objects:[Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Frame;

    and-int/lit8 v1, p4, 0xf

    or-int/lit8 v4, v1, 0x50

    const/4 v8, 0x1

    shr-int/2addr p5, v8

    and-int/lit8 p5, p5, 0x3

    or-int/lit16 v7, p5, 0x80

    move-object v1, p0

    move-object v2, p1

    move v5, p2

    move v6, p3

    invoke-virtual/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->compose(Ljava/util/List;[Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Frame;IIII)V

    .line 180
    const/4 p2, 0x2

    const/4 p3, 0x7

    if-eq p4, p2, :cond_0

    const/4 p2, 0x6

    if-eq p4, p2, :cond_0

    if-ne p4, p3, :cond_2

    :cond_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p2

    add-int/2addr v0, v8

    if-le p2, v0, :cond_2

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Drawing;

    new-instance p5, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Drawing;

    iget v2, p2, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Drawing;->x:I

    iget v3, p2, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Drawing;->y:I

    iget v4, p2, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Drawing;->tile:I

    if-ne p4, p3, :cond_1

    goto :goto_0

    :cond_1
    const/4 v8, 0x0

    :goto_0
    move v5, v8

    iget v6, p2, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Drawing;->renderY:F

    move-object v1, p5

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Drawing;-><init>(IIIIF)V

    invoke-interface {p1, v0, p5}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 181
    :cond_2
    return-void
.end method

.method radius(I)I
    .locals 1

    .line 166
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->frames:[Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Frame;

    array-length v0, v0

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->frames:[Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Frame;

    aget-object p1, v0, p1

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Frame;->radius:I

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    return p1
.end method

.method public render([B)Landroid/graphics/Bitmap;
    .locals 10

    .line 185
    const v0, 0xf000

    new-array v0, v0, [I

    .line 186
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/16 v3, 0xf0

    const/16 v4, 0x100

    if-ge v2, v3, :cond_1

    move v3, v1

    :goto_1
    if-ge v3, v4, :cond_0

    .line 187
    div-int/lit8 v5, v3, 0x8

    div-int/lit8 v6, v2, 0x8

    mul-int/lit8 v7, v6, 0x20

    add-int/2addr v7, v5

    invoke-static {p1, v7}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result v7

    div-int/lit8 v8, v6, 0x4

    mul-int/lit8 v8, v8, 0x8

    add-int/lit16 v8, v8, 0x3c0

    div-int/lit8 v9, v5, 0x4

    add-int/2addr v8, v9

    invoke-static {p1, v8}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->u([BI)I

    move-result v8

    .line 188
    rem-int/lit8 v6, v6, 0x4

    div-int/lit8 v6, v6, 0x2

    mul-int/lit8 v6, v6, 0x4

    rem-int/lit8 v5, v5, 0x4

    div-int/lit8 v5, v5, 0x2

    mul-int/lit8 v5, v5, 0x2

    add-int/2addr v6, v5

    shr-int v5, v8, v6

    and-int/lit8 v5, v5, 0x3

    mul-int/lit8 v7, v7, 0x10

    add-int/lit16 v7, v7, 0x1000

    and-int/lit8 v6, v2, 0x7

    add-int/2addr v7, v6

    .line 189
    and-int/lit8 v6, v3, 0x7

    rsub-int/lit8 v6, v6, 0x7

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->chr:[B

    aget-byte v8, v8, v7

    shr-int/2addr v8, v6

    and-int/lit8 v8, v8, 0x1

    iget-object v9, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->chr:[B

    add-int/lit8 v7, v7, 0x8

    aget-byte v7, v9, v7

    shr-int v6, v7, v6

    and-int/lit8 v6, v6, 0x1

    shl-int/lit8 v6, v6, 0x1

    or-int/2addr v6, v8

    .line 190
    mul-int/lit16 v7, v2, 0x100

    add-int/2addr v7, v3

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->colors:[I

    mul-int/lit8 v5, v5, 0x10

    add-int/2addr v5, v6

    aget v5, v8, v5

    aput v5, v0, v7

    .line 186
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 192
    :cond_1
    sget-object p1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v4, v3, p1}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method public room(I)Landroid/graphics/Bitmap;
    .locals 2

    .line 194
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->images:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->rooms:[[B

    aget-object v0, v0, p1

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->render([B)Landroid/graphics/Bitmap;

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->images:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-object v0
.end method

.method setColors([B)V
    .locals 4

    .line 183
    const/16 v0, 0x40

    new-array v1, v0, [I

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->colors:[I

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->colors:[I

    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->color([BI)I

    move-result v3

    aput v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public sprite(Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Drawing;[B)Landroid/graphics/Bitmap;
    .locals 11

    .line 196
    const/16 v0, 0x40

    new-array v1, v0, [I

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Drawing;->tile:I

    mul-int/lit8 v2, v2, 0x10

    .line 197
    const/4 v3, 0x0

    move v4, v3

    :goto_0
    const/16 v5, 0x8

    if-ge v4, v5, :cond_4

    move v6, v3

    :goto_1
    if-ge v6, v5, :cond_3

    .line 198
    iget v7, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Drawing;->attr:I

    and-int/2addr v7, v0

    if-eqz v7, :cond_0

    rsub-int/lit8 v7, v6, 0x7

    goto :goto_2

    :cond_0
    move v7, v6

    :goto_2
    iget v8, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Drawing;->attr:I

    and-int/lit16 v8, v8, 0x80

    if-eqz v8, :cond_1

    rsub-int/lit8 v8, v4, 0x7

    goto :goto_3

    :cond_1
    move v8, v4

    .line 199
    :goto_3
    rsub-int/lit8 v7, v7, 0x7

    iget-object v9, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->chr:[B

    add-int/2addr v8, v2

    aget-byte v9, v9, v8

    shr-int/2addr v9, v7

    and-int/lit8 v9, v9, 0x1

    iget-object v10, p0, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Region;->chr:[B

    add-int/2addr v8, v5

    aget-byte v8, v10, v8

    shr-int v7, v8, v7

    and-int/lit8 v7, v7, 0x1

    shl-int/lit8 v7, v7, 0x1

    or-int/2addr v7, v9

    .line 200
    mul-int/lit8 v8, v4, 0x8

    add-int/2addr v8, v6

    if-nez v7, :cond_2

    move v7, v3

    goto :goto_4

    :cond_2
    iget v9, p1, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState$Drawing;->attr:I

    and-int/lit8 v9, v9, 0x3

    mul-int/lit8 v9, v9, 0x10

    add-int/lit16 v9, v9, 0x100

    add-int/2addr v9, v7

    invoke-static {p2, v9}, Lcom/chimeragaming/pixelnavigator/games/metroidclassic/ClassicMetroidState;->color([BI)I

    move-result v7

    :goto_4
    aput v7, v1, v8

    .line 197
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 202
    :cond_4
    sget-object p1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v5, v5, p1}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method
