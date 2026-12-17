.class final Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Resources;
.super Ljava/lang/Object;
.source "DragonQuestVScenePainter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Resources"
.end annotation


# instance fields
.field final draws:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;",
            ">;"
        }
    .end annotation
.end field

.field loader:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Textures;

.field scene:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;

.field final textures:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Resources;->draws:Ljava/util/List;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Resources;->textures:Ljava/util/Map;

    return-void
.end method

.method synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$1;)V
    .locals 0

    .line 33
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Resources;-><init>()V

    return-void
.end method


# virtual methods
.method delete()V
    .locals 5

    .line 36
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Resources;->draws:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->vertices:I

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->indices:I

    filled-new-array {v2, v3}, [I

    move-result-object v2

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-static {v3, v2, v4}, Landroid/opengl/GLES20;->glDeleteBuffers(I[II)V

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->dynamicTexture:I

    if-eqz v2, :cond_0

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->dynamicTexture:I

    filled-new-array {v1}, [I

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v2, v1, v4}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    goto :goto_0

    .line 37
    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Resources;->draws:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Resources;->textures:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 38
    return-void
.end method
