.class public final Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Actor;
.super Ljava/lang/Object;
.source "DragonQuestVActors.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Actor"
.end annotation


# instance fields
.field public final matrices:[F

.field public final model:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;

.field public final node:I


# direct methods
.method constructor <init>(ILcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;[F)V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Actor;->node:I

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Actor;->model:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Actor;->matrices:[F

    return-void
.end method
