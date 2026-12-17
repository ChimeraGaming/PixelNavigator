.class final Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Cycle;
.super Ljava/lang/Object;
.source "DragonQuestIVTextureCycles.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Cycle"
.end annotation


# instance fields
.field final frames:[[B

.field final height:I

.field final index:I

.field final offset:I

.field final width:I

.field final x:I

.field final y:I


# direct methods
.method constructor <init>(IIIIII[[B)V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Cycle;->index:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Cycle;->offset:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Cycle;->x:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Cycle;->y:I

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Cycle;->width:I

    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Cycle;->height:I

    iput-object p7, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Cycle;->frames:[[B

    return-void
.end method
