.class final Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Actor;
.super Ljava/lang/Object;
.source "DragonQuestIVScenePainter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Actor"
.end annotation


# instance fields
.field final frame:[I

.field final image:Landroid/graphics/Bitmap;

.field final nativeActor:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Sprite;)V
    .locals 3

    .line 118
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Actor;->nativeActor:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;

    iget-object v0, p2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Sprite;->image:Landroid/graphics/Bitmap;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Actor;->image:Landroid/graphics/Bitmap;

    iget v0, p2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Sprite;->directions:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->angle:I

    neg-int v0, v0

    const/16 v1, 0x800

    iget v2, p2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Sprite;->directions:I

    div-int/2addr v1, v2

    add-int/2addr v0, v1

    const/16 v1, 0x1000

    invoke-static {v0, v1}, Ljava/lang/Math;->floorMod(II)I

    move-result v0

    iget v2, p2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Sprite;->directions:I

    div-int/2addr v1, v2

    div-int/2addr v0, v1

    :goto_0
    iget-object p2, p2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Sprite;->frames:[[I

    mul-int/lit8 v0, v0, 0x4

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->phase:I

    add-int/2addr v0, v1

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVActorPose;->frameIndex(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;I)I

    move-result p1

    aget-object p1, p2, p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Actor;->frame:[I

    return-void
.end method
