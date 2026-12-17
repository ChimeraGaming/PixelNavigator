.class public final Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame$Quad;
.super Ljava/lang/Object;
.source "DragonQuestIVTileFrame.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Quad"
.end annotation


# instance fields
.field public final column:I

.field public final flipY:Z

.field public final points:[F

.field public final row:I


# direct methods
.method constructor <init>(IIZ[F)V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame$Quad;->column:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame$Quad;->row:I

    iput-boolean p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame$Quad;->flipY:Z

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame$Quad;->points:[F

    return-void
.end method
