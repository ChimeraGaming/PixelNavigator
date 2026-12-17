.class final Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Sprite;
.super Ljava/lang/Object;
.source "DragonQuestIVAtlas.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Sprite"
.end annotation


# instance fields
.field final directions:I

.field final frames:[[I

.field final image:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Landroid/graphics/Bitmap;ILorg/json/JSONArray;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 114
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 115
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Sprite;->image:Landroid/graphics/Bitmap;

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Sprite;->directions:I

    invoke-virtual {p3}, Lorg/json/JSONArray;->length()I

    move-result p1

    const/4 p2, 0x2

    new-array p2, p2, [I

    const/4 v0, 0x1

    const/16 v1, 0x8

    aput v1, p2, v0

    const/4 v0, 0x0

    aput p1, p2, v0

    sget-object p1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {p1, p2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [[I

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Sprite;->frames:[[I

    .line 116
    move p1, v0

    :goto_0
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Sprite;->frames:[[I

    array-length p2, p2

    if-ge p1, p2, :cond_1

    invoke-virtual {p3, p1}, Lorg/json/JSONArray;->getJSONArray(I)Lorg/json/JSONArray;

    move-result-object p2

    move v2, v0

    :goto_1
    if-ge v2, v1, :cond_0

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Sprite;->frames:[[I

    aget-object v3, v3, p1

    invoke-virtual {p2, v2}, Lorg/json/JSONArray;->getInt(I)I

    move-result v4

    aput v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 117
    :cond_1
    return-void
.end method
