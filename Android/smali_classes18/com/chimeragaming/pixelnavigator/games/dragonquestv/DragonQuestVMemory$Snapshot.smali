.class public final Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory$Snapshot;
.super Ljava/lang/Object;
.source "DragonQuestVMemory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Snapshot"
.end annotation


# instance fields
.field public final actors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Actor;",
            ">;"
        }
    .end annotation
.end field

.field public final field:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;

.field public final pickups:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups$Pickup;",
            ">;"
        }
    .end annotation
.end field

.field public final sceneMeshes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneMesh;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Actor;",
            ">;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPickups$Pickup;",
            ">;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneMesh;",
            ">;)V"
        }
    .end annotation

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory$Snapshot;->field:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Field;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory$Snapshot;->actors:Ljava/util/List;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory$Snapshot;->pickups:Ljava/util/List;

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory$Snapshot;->sceneMeshes:Ljava/util/List;

    return-void
.end method
