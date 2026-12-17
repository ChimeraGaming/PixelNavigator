.class final Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileReader;
.super Ljava/lang/Object;
.source "DragonQuestIVTileReader.java"


# static fields
.field static final COUNT:J = 0xeb388L

.field static final POOL:J = 0xecf50L


# instance fields
.field count:I

.field nextCount:I

.field nextPool:J

.field pool:J


# direct methods
.method constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static number(Ljava/util/Map;J)J
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;J)J"
        }
    .end annotation

    .line 7
    const/4 v0, 0x4

    invoke-static {p0, p1, p2, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->collect(Ljava/util/Map;JI)[B

    move-result-object p0

    if-nez p0, :cond_0

    const-wide/16 p0, 0x0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->word([BI)J

    move-result-wide p0

    :goto_0
    return-wide p0
.end method


# virtual methods
.method decode(Ljava/util/Map;Ljava/util/Map;Z)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;Z)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 11
    const/4 v0, 0x0

    if-nez p3, :cond_4

    const-wide/32 v1, 0xeb388

    invoke-static {p2, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileReader;->number(Ljava/util/Map;J)J

    move-result-wide v1

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileReader;->nextCount:I

    int-to-long v3, p3

    cmp-long p3, v1, v3

    if-nez p3, :cond_4

    const-wide/32 v1, 0xecf50

    invoke-static {p2, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileReader;->number(Ljava/util/Map;J)J

    move-result-wide v1

    iget-wide v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileReader;->nextPool:J

    cmp-long p3, v1, v3

    if-nez p3, :cond_4

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileReader;->nextCount:I

    if-lez p3, :cond_0

    iget-wide v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileReader;->nextPool:J

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileReader;->nextCount:I

    mul-int/lit16 p3, p3, 0x94

    invoke-static {v1, v2, p3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->pointer(JI)Z

    move-result p3

    if-nez p3, :cond_0

    goto :goto_2

    :cond_0
    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileReader;->nextCount:I

    if-nez p3, :cond_1

    new-array p1, v0, [B

    goto :goto_1

    :cond_1
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileReader;->nextPool:J

    iget-wide v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileReader;->pool:J

    cmp-long p3, v0, v2

    if-nez p3, :cond_2

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileReader;->nextCount:I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileReader;->count:I

    if-ne p3, v0, :cond_2

    goto :goto_0

    :cond_2
    move-object p1, p2

    :goto_0
    iget-wide p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileReader;->nextPool:J

    invoke-static {p2, p3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->physical(J)J

    move-result-wide p2

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileReader;->nextCount:I

    mul-int/lit16 v0, v0, 0x94

    invoke-static {p1, p2, p3, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->collect(Ljava/util/Map;JI)[B

    move-result-object p1

    :goto_1
    if-nez p1, :cond_3

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    :cond_3
    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileReader;->nextCount:I

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->decode([BI)Ljava/util/List;

    move-result-object p1

    iget-wide p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileReader;->nextPool:J

    iput-wide p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileReader;->pool:J

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileReader;->nextCount:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileReader;->count:I

    return-object p1

    :cond_4
    :goto_2
    const-wide/16 p1, 0x0

    iput-wide p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileReader;->pool:J

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileReader;->count:I

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method dependent(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;Ljava/util/Map;Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "[B>;",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 9
    const-wide/32 v0, 0xeb388

    invoke-static {p2, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileReader;->number(Ljava/util/Map;J)J

    move-result-wide v2

    const-wide/16 v4, 0x800

    cmp-long v4, v2, v4

    if-gtz v4, :cond_0

    long-to-int v2, v2

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    iput v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileReader;->nextCount:I

    const-wide/32 v2, 0xecf50

    invoke-static {p2, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileReader;->number(Ljava/util/Map;J)J

    move-result-wide v4

    iput-wide v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileReader;->nextPool:J

    const/4 p2, 0x4

    invoke-virtual {p1, p3, v0, v1, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->request(Ljava/util/List;JI)V

    invoke-virtual {p1, p3, v2, v3, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->request(Ljava/util/List;JI)V

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileReader;->nextCount:I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileReader;->count:I

    if-ne p2, v0, :cond_1

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileReader;->nextPool:J

    iget-wide v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileReader;->pool:J

    cmp-long p2, v0, v2

    if-eqz p2, :cond_2

    :cond_1
    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileReader;->nextCount:I

    if-lez p2, :cond_2

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileReader;->nextPool:J

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileReader;->nextCount:I

    mul-int/lit16 p2, p2, 0x94

    invoke-static {v0, v1, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->pointer(JI)Z

    move-result p2

    if-eqz p2, :cond_2

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileReader;->nextPool:J

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->physical(J)J

    move-result-wide v0

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileReader;->nextCount:I

    mul-int/lit16 p2, p2, 0x94

    invoke-virtual {p1, p3, v0, v1, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->request(Ljava/util/List;JI)V

    :cond_2
    return-void
.end method

.method initial(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;",
            "Ljava/util/List<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 8
    const-wide/32 v0, 0xeb388

    const/4 v2, 0x4

    invoke-virtual {p1, p2, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->request(Ljava/util/List;JI)V

    const-wide/32 v0, 0xecf50

    invoke-virtual {p1, p2, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->request(Ljava/util/List;JI)V

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileReader;->count:I

    if-lez v0, :cond_0

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileReader;->pool:J

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileReader;->count:I

    mul-int/lit16 v2, v2, 0x94

    invoke-static {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->pointer(JI)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileReader;->pool:J

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->physical(J)J

    move-result-wide v0

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileReader;->count:I

    mul-int/lit16 v2, v2, 0x94

    invoke-virtual {p1, p2, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->request(Ljava/util/List;JI)V

    :cond_0
    return-void
.end method
