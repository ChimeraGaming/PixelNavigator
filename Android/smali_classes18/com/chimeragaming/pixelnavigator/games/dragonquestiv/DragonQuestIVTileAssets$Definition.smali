.class final Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets$Definition;
.super Ljava/lang/Object;
.source "DragonQuestIVTileAssets.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Definition"
.end annotation


# instance fields
.field final blank:[Z

.field final blend:[I

.field final columns:I

.field final count:I

.field final delta:I

.field final grid:[I

.field final height:I

.field final instance:I

.field final texture:Ljava/lang/String;

.field final tilePixels:I

.field final width:I


# direct methods
.method constructor <init>(IIIIIII[I[I[ZLjava/lang/String;)V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets$Definition;->instance:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets$Definition;->width:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets$Definition;->height:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets$Definition;->count:I

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets$Definition;->delta:I

    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets$Definition;->tilePixels:I

    iput p7, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets$Definition;->columns:I

    iput-object p8, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets$Definition;->grid:[I

    iput-object p9, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets$Definition;->blend:[I

    iput-object p10, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets$Definition;->blank:[Z

    iput-object p11, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets$Definition;->texture:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method cell(II)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 10
    if-ltz p1, :cond_0

    if-ltz p2, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets$Definition;->width:I

    if-ge p1, v0, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets$Definition;->height:I

    if-ge p2, v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets$Definition;->grid:[I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets$Definition;->width:I

    mul-int/2addr p2, v1

    add-int/2addr p2, p1

    aget p1, v0, p2

    return p1

    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Native tile cell bounds"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method matches(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;)Z
    .locals 4

    .line 9
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->instance:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets$Definition;->instance:I

    if-ne v0, v1, :cond_0

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->width:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets$Definition;->width:I

    if-ne v0, v1, :cond_0

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->height:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets$Definition;->height:I

    if-ne v0, v1, :cond_0

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->definitionCount:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets$Definition;->count:I

    if-ne v0, v1, :cond_0

    iget-wide v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->grid:J

    iget-wide v2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->definitions:J

    sub-long/2addr v0, v2

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets$Definition;->delta:I

    int-to-long v2, p1

    cmp-long p1, v0, v2

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
