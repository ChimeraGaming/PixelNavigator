.class final Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Selected;
.super Ljava/lang/Object;
.source "DragonQuestVBaseLights.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Selected"
.end annotation


# instance fields
.field final direction:[F

.field final source:[F

.field final strength:F


# direct methods
.method constructor <init>([F[FF)V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Selected;->source:[F

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Selected;->direction:[F

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Selected;->strength:F

    return-void
.end method
