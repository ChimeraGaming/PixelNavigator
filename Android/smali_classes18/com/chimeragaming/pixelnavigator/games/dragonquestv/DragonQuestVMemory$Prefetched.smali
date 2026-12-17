.class final Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory$Prefetched;
.super Ljava/lang/Object;
.source "DragonQuestVMemory.java"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Memory;
.implements Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Memory;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Prefetched"
.end annotation


# instance fields
.field final blocks:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/ArrayDeque<",
            "[B>;>;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/ArrayDeque<",
            "[B>;>;)V"
        }
    .end annotation

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory$Prefetched;->blocks:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public read(II)[B
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 73
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory$Prefetched;->blocks:Ljava/util/Map;

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->access$000(II)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/ArrayDeque;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_0

    invoke-virtual {p1}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    return-object p1

    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Native layout changed"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public readMany([I[I)[[B
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 74
    array-length v0, p1

    new-array v1, v0, [[B

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    aget v3, p1, v2

    aget v4, p2, v2

    invoke-virtual {p0, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory$Prefetched;->read(II)[B

    move-result-object v3

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method
