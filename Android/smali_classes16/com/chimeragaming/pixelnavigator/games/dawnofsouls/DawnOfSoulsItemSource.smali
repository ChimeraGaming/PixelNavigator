.class interface abstract Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItemSource;
.super Ljava/lang/Object;
.source "DawnOfSoulsItemSource.java"


# virtual methods
.method public abstract chest(Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems$Item;Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$Frame;
.end method

.method public abstract collected(Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems$Item;Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;)Z
.end method

.method public abstract items(Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Snapshot;",
            ")",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems$Item;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation
.end method
