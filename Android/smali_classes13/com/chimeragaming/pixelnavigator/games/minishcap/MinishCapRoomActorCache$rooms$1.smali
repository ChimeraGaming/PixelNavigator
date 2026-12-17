.class public final Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$rooms$1;
.super Ljava/util/LinkedHashMap;
.source "MinishCapRoomActorCache.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache;-><init>(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/LinkedHashMap<",
        "Ljava/lang/Integer;",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$RoomCache;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000#\n\u0000\n\u0002\u0018\u0002\n\u0002\u0010\u0008\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\'\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u001e\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u00030\u0001j\u000e\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u0003`\u0004J\u001e\u0010\u0005\u001a\u00020\u00062\u0014\u0010\u0007\u001a\u0010\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u0008H\u0014\u00a8\u0006\t"
    }
    d2 = {
        "com/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$rooms$1",
        "Ljava/util/LinkedHashMap;",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$RoomCache;",
        "Lkotlin/collections/LinkedHashMap;",
        "removeEldestEntry",
        "",
        "eldest",
        "",
        "app_debug"
    }
    k = 0x1
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache;I)V
    .locals 2
    .param p1, "$receiver"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache;
    .param p2, "$super_call_param$1"    # I

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$rooms$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache;

    .line 62
    const/high16 v0, 0x3f400000    # 0.75f

    const/4 v1, 0x1

    invoke-direct {p0, p2, v0, v1}, Ljava/util/LinkedHashMap;-><init>(IFZ)V

    return-void
.end method


# virtual methods
.method public bridge containsKey(Ljava/lang/Integer;)Z
    .locals 1
    .param p1, "p0"    # Ljava/lang/Integer;

    .line 62
    invoke-super {p0, p1}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public final bridge containsKey(Ljava/lang/Object;)Z
    .locals 1
    .param p1, "key"    # Ljava/lang/Object;

    .line 62
    instance-of v0, p1, Ljava/lang/Integer;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    move-object v0, p1

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$rooms$1;->containsKey(Ljava/lang/Integer;)Z

    move-result v0

    return v0
.end method

.method public bridge containsValue(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$RoomCache;)Z
    .locals 1
    .param p1, "p0"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$RoomCache;

    .line 62
    invoke-super {p0, p1}, Ljava/util/LinkedHashMap;->containsValue(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public final bridge containsValue(Ljava/lang/Object;)Z
    .locals 1
    .param p1, "value"    # Ljava/lang/Object;

    .line 62
    instance-of v0, p1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$RoomCache;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    move-object v0, p1

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$RoomCache;

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$rooms$1;->containsValue(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$RoomCache;)Z

    move-result v0

    return v0
.end method

.method public final bridge entrySet()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$RoomCache;",
            ">;>;"
        }
    .end annotation

    .line 62
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$rooms$1;->getEntries()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public bridge get(Ljava/lang/Integer;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$RoomCache;
    .locals 1
    .param p1, "p0"    # Ljava/lang/Integer;

    .line 62
    invoke-super {p0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$RoomCache;

    return-object v0
.end method

.method public final bridge get(Ljava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$RoomCache;
    .locals 1
    .param p1, "key"    # Ljava/lang/Object;

    .line 62
    instance-of v0, p1, Ljava/lang/Integer;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    move-object v0, p1

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$rooms$1;->get(Ljava/lang/Integer;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$RoomCache;

    move-result-object v0

    return-object v0
.end method

.method public final bridge synthetic get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "key"    # Ljava/lang/Object;

    .line 62
    instance-of v0, p1, Ljava/lang/Integer;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    move-object v0, p1

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$rooms$1;->get(Ljava/lang/Integer;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$RoomCache;

    move-result-object v0

    return-object v0
.end method

.method public bridge getEntries()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$RoomCache;",
            ">;>;"
        }
    .end annotation

    .line 62
    invoke-super {p0}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public bridge getKeys()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 62
    invoke-super {p0}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public bridge getOrDefault(Ljava/lang/Integer;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$RoomCache;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$RoomCache;
    .locals 1
    .param p1, "p0"    # Ljava/lang/Integer;
    .param p2, "p1"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$RoomCache;

    .line 62
    invoke-super {p0, p1, p2}, Ljava/util/LinkedHashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$RoomCache;

    return-object v0
.end method

.method public final bridge getOrDefault(Ljava/lang/Object;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$RoomCache;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$RoomCache;
    .locals 1
    .param p1, "key"    # Ljava/lang/Object;
    .param p2, "defaultValue"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$RoomCache;

    .line 62
    instance-of v0, p1, Ljava/lang/Integer;

    if-nez v0, :cond_0

    return-object p2

    :cond_0
    move-object v0, p1

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {p0, v0, p2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$rooms$1;->getOrDefault(Ljava/lang/Integer;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$RoomCache;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$RoomCache;

    move-result-object v0

    return-object v0
.end method

.method public final bridge synthetic getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p1, "key"    # Ljava/lang/Object;
    .param p2, "defaultValue"    # Ljava/lang/Object;

    .line 62
    instance-of v0, p1, Ljava/lang/Integer;

    if-nez v0, :cond_0

    return-object p2

    :cond_0
    move-object v0, p1

    check-cast v0, Ljava/lang/Integer;

    move-object v1, p2

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$RoomCache;

    invoke-virtual {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$rooms$1;->getOrDefault(Ljava/lang/Integer;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$RoomCache;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$RoomCache;

    move-result-object v0

    return-object v0
.end method

.method public bridge getSize()I
    .locals 1

    .line 62
    invoke-super {p0}, Ljava/util/LinkedHashMap;->size()I

    move-result v0

    return v0
.end method

.method public bridge getValues()Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$RoomCache;",
            ">;"
        }
    .end annotation

    .line 62
    invoke-super {p0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    return-object v0
.end method

.method public final bridge keySet()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 62
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$rooms$1;->getKeys()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public bridge remove(Ljava/lang/Integer;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$RoomCache;
    .locals 1
    .param p1, "p0"    # Ljava/lang/Integer;

    .line 62
    invoke-super {p0, p1}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$RoomCache;

    return-object v0
.end method

.method public final bridge remove(Ljava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$RoomCache;
    .locals 1
    .param p1, "key"    # Ljava/lang/Object;

    .line 62
    instance-of v0, p1, Ljava/lang/Integer;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    move-object v0, p1

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$rooms$1;->remove(Ljava/lang/Integer;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$RoomCache;

    move-result-object v0

    return-object v0
.end method

.method public final bridge synthetic remove(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "key"    # Ljava/lang/Object;

    .line 62
    instance-of v0, p1, Ljava/lang/Integer;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    move-object v0, p1

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$rooms$1;->remove(Ljava/lang/Integer;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$RoomCache;

    move-result-object v0

    return-object v0
.end method

.method public bridge remove(Ljava/lang/Integer;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$RoomCache;)Z
    .locals 1
    .param p1, "p0"    # Ljava/lang/Integer;
    .param p2, "p1"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$RoomCache;

    .line 62
    invoke-super {p0, p1, p2}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public final bridge remove(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 2
    .param p1, "key"    # Ljava/lang/Object;
    .param p2, "value"    # Ljava/lang/Object;

    .line 62
    instance-of v0, p1, Ljava/lang/Integer;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    instance-of v0, p2, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$RoomCache;

    if-nez v0, :cond_1

    return v1

    :cond_1
    move-object v0, p1

    check-cast v0, Ljava/lang/Integer;

    move-object v1, p2

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$RoomCache;

    invoke-virtual {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$rooms$1;->remove(Ljava/lang/Integer;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$RoomCache;)Z

    move-result v0

    return v0
.end method

.method protected removeEldestEntry(Ljava/util/Map$Entry;)Z
    .locals 2
    .param p1, "eldest"    # Ljava/util/Map$Entry;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$RoomCache;",
            ">;)Z"
        }
    .end annotation

    .line 64
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$rooms$1;->size()I

    move-result v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$rooms$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache;

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache;->access$getRoomCapacity$p(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache;)I

    move-result v1

    if-le v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public final bridge size()I
    .locals 1

    .line 62
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$rooms$1;->getSize()I

    move-result v0

    return v0
.end method

.method public final bridge values()Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$RoomCache;",
            ">;"
        }
    .end annotation

    .line 62
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$rooms$1;->getValues()Ljava/util/Collection;

    move-result-object v0

    return-object v0
.end method
