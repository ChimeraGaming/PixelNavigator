.class final Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;
.super Ljava/lang/Object;
.source "DragonQuestVTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Update"
.end annotation


# instance fields
.field final actors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Actor;",
            ">;"
        }
    .end annotation
.end field

.field final atlas:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;

.field final camera:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCamera;

.field final field:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;

.field final layers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Layer;",
            ">;"
        }
    .end annotation
.end field

.field final nativeLights:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;",
            ">;"
        }
    .end annotation
.end field

.field final nativeMaterials:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Value;",
            ">;>;"
        }
    .end annotation
.end field

.field final nativeMatrices:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[F>;"
        }
    .end annotation
.end field

.field final nativeTextures:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Frame;",
            ">;>;"
        }
    .end annotation
.end field

.field final nativeWeights:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[F>;"
        }
    .end annotation
.end field

.field final pickups:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas$Pickup;",
            ">;"
        }
    .end annotation
.end field

.field final readNanos:J

.field final sampled:J

.field final scene:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCamera;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;JJ)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCamera;",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas$Pickup;",
            ">;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Actor;",
            ">;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneMesh;",
            ">;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Layer;",
            ">;JJ)V"
        }
    .end annotation

    .line 117
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;->field:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;->scene:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;->camera:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCamera;

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;->atlas:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;->pickups:Ljava/util/List;

    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;->actors:Ljava/util/List;

    iput-object p8, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;->layers:Ljava/util/List;

    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    new-instance p3, Ljava/util/HashMap;

    invoke-direct {p3}, Ljava/util/HashMap;-><init>()V

    new-instance p4, Ljava/util/HashMap;

    invoke-direct {p4}, Ljava/util/HashMap;-><init>()V

    new-instance p5, Ljava/util/HashMap;

    invoke-direct {p5}, Ljava/util/HashMap;-><init>()V

    new-instance p6, Ljava/util/HashMap;

    invoke-direct {p6}, Ljava/util/HashMap;-><init>()V

    invoke-interface {p7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p7

    :cond_0
    :goto_0
    invoke-interface {p7}, Ljava/util/Iterator;->hasNext()Z

    move-result p8

    if-eqz p8, :cond_1

    invoke-interface {p7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p8

    check-cast p8, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneMesh;

    iget v0, p8, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneMesh;->sceneAddress:I

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;->sceneAddress:I

    if-ne v0, v1, :cond_0

    iget-object v0, p8, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneMesh;->nativeIdentity:Ljava/lang/String;

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;->nativeIdentity:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p8, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneMesh;->name:Ljava/lang/String;

    iget-object v1, p8, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneMesh;->matrix:[F

    invoke-interface {p2, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p8, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneMesh;->name:Ljava/lang/String;

    iget-object v1, p8, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneMesh;->weights:[F

    invoke-interface {p3, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p8, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneMesh;->name:Ljava/lang/String;

    iget-object v1, p8, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneMesh;->textures:Ljava/util/Map;

    invoke-interface {p4, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p8, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneMesh;->name:Ljava/lang/String;

    iget-object v1, p8, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneMesh;->materials:Ljava/util/Map;

    invoke-interface {p5, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p8, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneMesh;->name:Ljava/lang/String;

    iget-object p8, p8, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneMesh;->light:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;

    invoke-interface {p6, v0, p8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_1
    invoke-static {p2}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;->nativeMatrices:Ljava/util/Map;

    invoke-static {p3}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;->nativeWeights:Ljava/util/Map;

    invoke-static {p4}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;->nativeTextures:Ljava/util/Map;

    invoke-static {p5}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;->nativeMaterials:Ljava/util/Map;

    invoke-static {p6}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;->nativeLights:Ljava/util/Map;

    iput-wide p9, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;->sampled:J

    iput-wide p11, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Update;->readNanos:J

    return-void
.end method
