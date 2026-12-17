.class public final Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneMesh;
.super Ljava/lang/Object;
.source "DragonQuestVActors.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "SceneMesh"
.end annotation


# instance fields
.field public final light:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;

.field public final materials:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Value;",
            ">;"
        }
    .end annotation
.end field

.field public final matrix:[F

.field public final name:Ljava/lang/String;

.field public final nativeIdentity:Ljava/lang/String;

.field public final sceneAddress:I

.field public final textures:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Frame;",
            ">;"
        }
    .end annotation
.end field

.field public final weights:[F


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;I[F[FLjava/util/Map;Ljava/util/Map;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I[F[F",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Frame;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Value;",
            ">;)V"
        }
    .end annotation

    .line 22
    sget-object v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting;->NONE:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object v6, p6

    move-object/from16 v7, p7

    invoke-direct/range {v0 .. v8}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneMesh;-><init>(Ljava/lang/String;Ljava/lang/String;I[F[FLjava/util/Map;Ljava/util/Map;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;)V

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;I[F[FLjava/util/Map;Ljava/util/Map;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "I[F[F",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Frame;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Value;",
            ">;",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;",
            ")V"
        }
    .end annotation

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p8, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneMesh;->light:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;

    iput-object p7, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneMesh;->materials:Ljava/util/Map;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneMesh;->name:Ljava/lang/String;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneMesh;->nativeIdentity:Ljava/lang/String;

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneMesh;->sceneAddress:I

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneMesh;->matrix:[F

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneMesh;->weights:[F

    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneMesh;->textures:Ljava/util/Map;

    return-void
.end method
