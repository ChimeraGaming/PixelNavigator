.class final Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Texture;
.super Ljava/lang/Object;
.source "DragonQuestVScenePainter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Texture"
.end annotation


# instance fields
.field final bytes:J

.field final height:I

.field final id:I

.field final width:I


# direct methods
.method constructor <init>(IJII)V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Texture;->id:I

    iput-wide p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Texture;->bytes:J

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Texture;->width:I

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Texture;->height:I

    return-void
.end method
