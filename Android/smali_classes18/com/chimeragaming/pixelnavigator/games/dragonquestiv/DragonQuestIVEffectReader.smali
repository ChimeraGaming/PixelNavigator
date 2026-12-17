.class final Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;
.super Ljava/lang/Object;
.source "DragonQuestIVEffectReader.java"


# static fields
.field static final COUNT:J = 0xf8448L

.field static final FIELD:J = 0xe9528L

.field static final POOL:J = 0xfd444L


# instance fields
.field count:I

.field field:J

.field nextCount:I

.field nextField:J

.field nextPool:J

.field pool:J

.field source:J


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

    .line 13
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
    .locals 7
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
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 21
    const/4 v0, 0x0

    if-nez p3, :cond_8

    const-wide/32 v1, 0xe9528

    invoke-static {p2, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->number(Ljava/util/Map;J)J

    move-result-wide v1

    iget-wide v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->nextField:J

    cmp-long p3, v1, v3

    if-nez p3, :cond_8

    const-wide/32 v1, 0xfd444

    invoke-static {p2, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->number(Ljava/util/Map;J)J

    move-result-wide v1

    iget-wide v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->nextPool:J

    cmp-long p3, v1, v3

    if-nez p3, :cond_8

    const-wide/32 v1, 0xf8448

    invoke-static {p2, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->number(Ljava/util/Map;J)J

    move-result-wide v1

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->nextCount:I

    int-to-long v3, p3

    cmp-long p3, v1, v3

    if-nez p3, :cond_8

    iget-wide v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->nextField:J

    const/16 p3, 0x2c

    invoke-static {v1, v2, p3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->pointer(JI)Z

    move-result p3

    if-eqz p3, :cond_8

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->nextCount:I

    if-lez p3, :cond_0

    iget-wide v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->nextPool:J

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->nextCount:I

    mul-int/lit8 p3, p3, 0x6c

    invoke-static {v1, v2, p3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->pointer(JI)Z

    move-result p3

    if-nez p3, :cond_0

    goto/16 :goto_3

    .line 22
    :cond_0
    iget-wide v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->nextField:J

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->physical(J)J

    move-result-wide v1

    const-wide/16 v3, 0x14

    add-long/2addr v1, v3

    iget-wide v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->nextField:J

    iget-wide v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->field:J

    cmp-long p3, v3, v5

    if-nez p3, :cond_1

    move-object p3, p1

    goto :goto_0

    :cond_1
    move-object p3, p2

    :goto_0
    const/16 v3, 0xc

    invoke-static {p3, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->collect(Ljava/util/Map;JI)[B

    move-result-object p3

    if-nez p3, :cond_2

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    :cond_2
    invoke-static {p3, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->integer([BI)I

    move-result v1

    const/4 v2, 0x4

    invoke-static {p3, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->word([BI)J

    move-result-wide v2

    if-ltz v1, :cond_7

    const p3, 0xffff

    if-gt v1, p3, :cond_7

    if-lez v1, :cond_3

    const/16 p3, 0x8

    invoke-static {v2, v3, p3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->pointer(JI)Z

    move-result p3

    if-eqz p3, :cond_7

    .line 23
    :cond_3
    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->nextCount:I

    if-nez p3, :cond_4

    new-array p1, v0, [B

    goto :goto_2

    :cond_4
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->nextPool:J

    iget-wide v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->pool:J

    cmp-long p3, v0, v4

    if-nez p3, :cond_5

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->nextCount:I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->count:I

    if-ne p3, v0, :cond_5

    goto :goto_1

    :cond_5
    move-object p1, p2

    :goto_1
    iget-wide p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->nextPool:J

    invoke-static {p2, p3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->physical(J)J

    move-result-wide p2

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->nextCount:I

    mul-int/lit8 v0, v0, 0x6c

    invoke-static {p1, p2, p3, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->collect(Ljava/util/Map;JI)[B

    move-result-object p1

    :goto_2
    if-nez p1, :cond_6

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    :cond_6
    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->nextCount:I

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;->decode([BI)Ljava/util/List;

    move-result-object p1

    iget-wide p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->nextField:J

    iput-wide p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->field:J

    iget-wide p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->nextPool:J

    iput-wide p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->pool:J

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->nextCount:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->count:I

    iput-wide v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->source:J

    return-object p1

    .line 22
    :cond_7
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Native animated field section bounds"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 21
    :cond_8
    :goto_3
    const-wide/16 p1, 0x0

    iput-wide p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->source:J

    iput-wide p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->pool:J

    iput-wide p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->field:J

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->count:I

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method dependent(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;Ljava/util/Map;Ljava/util/List;)V
    .locals 10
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

    .line 15
    const-wide/32 v0, 0xe9528

    invoke-static {p2, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->number(Ljava/util/Map;J)J

    move-result-wide v2

    iput-wide v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->nextField:J

    const-wide/32 v2, 0xfd444

    invoke-static {p2, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->number(Ljava/util/Map;J)J

    move-result-wide v4

    iput-wide v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->nextPool:J

    const-wide/32 v4, 0xf8448

    invoke-static {p2, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->number(Ljava/util/Map;J)J

    move-result-wide v6

    const-wide/16 v8, 0x800

    cmp-long p2, v6, v8

    if-gtz p2, :cond_0

    long-to-int p2, v6

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->nextCount:I

    .line 16
    const/4 p2, 0x4

    invoke-virtual {p1, p3, v0, v1, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->request(Ljava/util/List;JI)V

    invoke-virtual {p1, p3, v4, v5, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->request(Ljava/util/List;JI)V

    invoke-virtual {p1, p3, v2, v3, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->request(Ljava/util/List;JI)V

    .line 17
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->nextField:J

    iget-wide v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->field:J

    cmp-long p2, v0, v2

    if-eqz p2, :cond_1

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->nextField:J

    const/16 p2, 0x2c

    invoke-static {v0, v1, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->pointer(JI)Z

    move-result p2

    if-eqz p2, :cond_1

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->nextField:J

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->physical(J)J

    move-result-wide v0

    const-wide/16 v2, 0x14

    add-long/2addr v0, v2

    const/16 p2, 0xc

    invoke-virtual {p1, p3, v0, v1, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->request(Ljava/util/List;JI)V

    .line 18
    :cond_1
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->nextPool:J

    iget-wide v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->pool:J

    cmp-long p2, v0, v2

    if-nez p2, :cond_2

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->nextCount:I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->count:I

    if-eq p2, v0, :cond_3

    :cond_2
    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->nextCount:I

    if-lez p2, :cond_3

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->nextPool:J

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->nextCount:I

    mul-int/lit8 p2, p2, 0x6c

    invoke-static {v0, v1, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->pointer(JI)Z

    move-result p2

    if-eqz p2, :cond_3

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->nextPool:J

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->physical(J)J

    move-result-wide v0

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->nextCount:I

    mul-int/lit8 p2, p2, 0x6c

    invoke-virtual {p1, p3, v0, v1, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->request(Ljava/util/List;JI)V

    .line 19
    :cond_3
    return-void
.end method

.method initial(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;Ljava/util/List;)V
    .locals 4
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

    .line 9
    const-wide/32 v0, 0xe9528

    const/4 v2, 0x4

    invoke-virtual {p1, p2, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->request(Ljava/util/List;JI)V

    const-wide/32 v0, 0xf8448

    invoke-virtual {p1, p2, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->request(Ljava/util/List;JI)V

    const-wide/32 v0, 0xfd444

    invoke-virtual {p1, p2, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->request(Ljava/util/List;JI)V

    .line 10
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->field:J

    const/16 v2, 0x2c

    invoke-static {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->pointer(JI)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->field:J

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->physical(J)J

    move-result-wide v0

    const-wide/16 v2, 0x14

    add-long/2addr v0, v2

    const/16 v2, 0xc

    invoke-virtual {p1, p2, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->request(Ljava/util/List;JI)V

    .line 11
    :cond_0
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->count:I

    if-lez v0, :cond_1

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->pool:J

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->count:I

    mul-int/lit8 v2, v2, 0x6c

    invoke-static {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->pointer(JI)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->pool:J

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->physical(J)J

    move-result-wide v0

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectReader;->count:I

    mul-int/lit8 v2, v2, 0x6c

    invoke-virtual {p1, p2, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->request(Ljava/util/List;JI)V

    .line 12
    :cond_1
    return-void
.end method
