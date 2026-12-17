.class final Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;
.super Ljava/lang/Object;
.source "DragonQuestIVAtlas.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "MapImage"
.end annotation


# instance fields
.field final height:I

.field final key:Ljava/lang/String;

.field final originX:F

.field final originY:F

.field final scale:F

.field final tiles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Tile;",
            ">;"
        }
    .end annotation
.end field

.field volatile visible:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$TileDrawing;",
            ">;"
        }
    .end annotation
.end field

.field final width:I


# direct methods
.method constructor <init>(Ljava/lang/String;IIFFFLjava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "IIFFF",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Tile;",
            ">;)V"
        }
    .end annotation

    .line 124
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 123
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;->visible:Ljava/util/List;

    .line 124
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;->key:Ljava/lang/String;

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;->width:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;->height:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;->originX:F

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;->originY:F

    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;->scale:F

    iput-object p7, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;->tiles:Ljava/util/List;

    return-void
.end method


# virtual methods
.method draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .locals 4

    .line 127
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;->visible:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$TileDrawing;

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$TileDrawing;->image:Landroid/graphics/Bitmap;

    const/4 v3, 0x0

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$TileDrawing;->area:Landroid/graphics/RectF;

    invoke-virtual {p1, v2, v3, v1, p2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method x(F)F
    .locals 2

    .line 125
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;->originX:F

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;->scale:F

    mul-float/2addr p1, v1

    add-float/2addr v0, p1

    return v0
.end method

.method y(FF)F
    .locals 2

    .line 126
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;->originY:F

    neg-float p2, p2

    const/high16 v1, 0x3f400000    # 0.75f

    mul-float/2addr p2, v1

    mul-float/2addr p1, v1

    add-float/2addr p2, p1

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$MapImage;->scale:F

    mul-float/2addr p2, p1

    add-float/2addr v0, p2

    return v0
.end method
