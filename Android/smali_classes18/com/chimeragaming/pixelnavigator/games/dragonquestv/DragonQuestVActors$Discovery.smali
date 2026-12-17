.class final Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Discovery;
.super Ljava/lang/Object;
.source "DragonQuestVActors.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Discovery"
.end annotation


# instance fields
.field final memory:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Memory;

.field final pages:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "[B>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Memory;)V
    .locals 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Discovery;->pages:Ljava/util/Map;

    .line 31
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Discovery;->memory:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Memory;

    return-void
.end method


# virtual methods
.method read(II)[B
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 33
    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->address(II)Z

    move-result v0

    if-eqz v0, :cond_4

    new-array v0, p2, [B

    const/4 v1, 0x0

    .line 34
    :goto_0
    if-ge v1, p2, :cond_3

    add-int v2, p1, v1

    and-int/lit16 v3, v2, -0x2000

    sub-int/2addr v2, v3

    sub-int v4, p2, v1

    rsub-int v5, v2, 0x2000

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Discovery;->pages:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    if-nez v5, :cond_2

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Discovery;->pages:Ljava/util/Map;

    invoke-interface {v5}, Ljava/util/Map;->size()I

    move-result v5

    const/16 v6, 0x100

    if-lt v5, v6, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Discovery;->memory:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Memory;

    invoke-interface {v0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Memory;->read(II)[B

    move-result-object p1

    return-object p1

    :cond_0
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Discovery;->memory:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Memory;

    const/16 v6, 0x2000

    invoke-interface {v5, v3, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Memory;->read(II)[B

    move-result-object v5

    if-eqz v5, :cond_1

    array-length v7, v5

    if-ne v7, v6, :cond_1

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Discovery;->pages:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v6, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Incomplete native heap page"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    :goto_1
    invoke-static {v5, v2, v0, v1, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/2addr v1, v4

    goto :goto_0

    :cond_3
    return-object v0

    .line 33
    :cond_4
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Native discovery bounds"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
