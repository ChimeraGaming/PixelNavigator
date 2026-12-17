.class final Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas$MapImage;
.super Ljava/lang/Object;
.source "DragonWarriorAtlas.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "MapImage"
.end annotation


# instance fields
.field final image:Landroid/graphics/Bitmap;

.field final key:Ljava/lang/String;

.field final name:Ljava/lang/String;

.field final regions:Lorg/json/JSONArray;

.field final sheet:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Lorg/json/JSONArray;)V
    .locals 0

    .line 110
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas$MapImage;->key:Ljava/lang/String;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas$MapImage;->name:Ljava/lang/String;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas$MapImage;->image:Landroid/graphics/Bitmap;

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas$MapImage;->sheet:Landroid/graphics/Bitmap;

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas$MapImage;->regions:Lorg/json/JSONArray;

    return-void
.end method


# virtual methods
.method bounds(II)Landroid/graphics/RectF;
    .locals 9

    .line 112
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas$MapImage;->regions:Lorg/json/JSONArray;

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas$MapImage;->regions:Lorg/json/JSONArray;

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 113
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas$MapImage;->regions:Lorg/json/JSONArray;

    invoke-virtual {v2, v1}, Lorg/json/JSONArray;->optJSONArray(I)Lorg/json/JSONArray;

    move-result-object v2

    if-nez v2, :cond_0

    goto :goto_1

    .line 114
    :cond_0
    new-instance v3, Landroid/graphics/RectF;

    invoke-virtual {v2, v0}, Lorg/json/JSONArray;->optInt(I)I

    move-result v4

    int-to-float v4, v4

    const/4 v5, 0x1

    invoke-virtual {v2, v5}, Lorg/json/JSONArray;->optInt(I)I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v2, v0}, Lorg/json/JSONArray;->optInt(I)I

    move-result v7

    const/4 v8, 0x2

    invoke-virtual {v2, v8}, Lorg/json/JSONArray;->optInt(I)I

    move-result v8

    add-int/2addr v7, v8

    int-to-float v7, v7

    invoke-virtual {v2, v5}, Lorg/json/JSONArray;->optInt(I)I

    move-result v5

    const/4 v8, 0x3

    invoke-virtual {v2, v8}, Lorg/json/JSONArray;->optInt(I)I

    move-result v2

    add-int/2addr v5, v2

    int-to-float v2, v5

    invoke-direct {v3, v4, v6, v7, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 115
    int-to-float v2, p1

    int-to-float v4, p2

    invoke-virtual {v3, v2, v4}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v2

    if-eqz v2, :cond_1

    return-object v3

    .line 112
    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 117
    :cond_2
    new-instance p1, Landroid/graphics/RectF;

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas$MapImage;->image:Landroid/graphics/Bitmap;

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p2

    int-to-float p2, p2

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwarrior/DragonWarriorAtlas$MapImage;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v0, v0

    const/4 v1, 0x0

    invoke-direct {p1, v1, v1, p2, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object p1
.end method
