.class final Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Node;
.super Ljava/lang/Object;
.source "DragonQuestVActors.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Node"
.end annotation


# instance fields
.field actor:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Cached;

.field address:I

.field boneBase:I

.field geometry:I

.field meshName:Ljava/lang/String;

.field morphCount:I

.field morphPointer:I

.field nameBytes:[B

.field nameRecord:I

.field next:I

.field parent:I

.field previous:I

.field sceneSource:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$SceneSource;

.field selection:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Selection;

.field source:I

.field type:I


# direct methods
.method constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
