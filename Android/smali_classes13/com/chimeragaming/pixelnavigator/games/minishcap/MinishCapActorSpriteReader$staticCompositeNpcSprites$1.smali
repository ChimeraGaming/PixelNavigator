.class public final Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$staticCompositeNpcSprites$1;
.super Ljava/util/LinkedHashMap;
.source "MinishCapActorSpriteReader.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/LinkedHashMap<",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000#\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\'\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u001e\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u00030\u0001j\u000e\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u0003`\u0004J\u001e\u0010\u0005\u001a\u00020\u00062\u0014\u0010\u0007\u001a\u0010\u0012\u0004\u0012\u00020\u0002\u0012\u0004\u0012\u00020\u0003\u0018\u00010\u0008H\u0014\u00a8\u0006\t"
    }
    d2 = {
        "com/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$staticCompositeNpcSprites$1",
        "Ljava/util/LinkedHashMap;",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;",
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


# direct methods
.method constructor <init>()V
    .locals 3

    .line 200
    const/high16 v0, 0x3f400000    # 0.75f

    const/4 v1, 0x1

    const/16 v2, 0x20

    invoke-direct {p0, v2, v0, v1}, Ljava/util/LinkedHashMap;-><init>(IFZ)V

    return-void
.end method


# virtual methods
.method public bridge containsKey(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;)Z
    .locals 1
    .param p1, "p0"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;

    .line 200
    invoke-super {p0, p1}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public final bridge containsKey(Ljava/lang/Object;)Z
    .locals 1
    .param p1, "key"    # Ljava/lang/Object;

    .line 200
    instance-of v0, p1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    move-object v0, p1

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$staticCompositeNpcSprites$1;->containsKey(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;)Z

    move-result v0

    return v0
.end method

.method public bridge containsValue(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;)Z
    .locals 1
    .param p1, "p0"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;

    .line 200
    invoke-super {p0, p1}, Ljava/util/LinkedHashMap;->containsValue(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public final bridge containsValue(Ljava/lang/Object;)Z
    .locals 1
    .param p1, "value"    # Ljava/lang/Object;

    .line 200
    instance-of v0, p1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    move-object v0, p1

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$staticCompositeNpcSprites$1;->containsValue(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;)Z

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
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;",
            ">;>;"
        }
    .end annotation

    .line 200
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$staticCompositeNpcSprites$1;->getEntries()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public bridge get(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;
    .locals 1
    .param p1, "p0"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;

    .line 200
    invoke-super {p0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;

    return-object v0
.end method

.method public final bridge get(Ljava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;
    .locals 1
    .param p1, "key"    # Ljava/lang/Object;

    .line 200
    instance-of v0, p1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    move-object v0, p1

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$staticCompositeNpcSprites$1;->get(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;

    move-result-object v0

    return-object v0
.end method

.method public final bridge synthetic get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "key"    # Ljava/lang/Object;

    .line 200
    instance-of v0, p1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    move-object v0, p1

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$staticCompositeNpcSprites$1;->get(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;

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
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;",
            ">;>;"
        }
    .end annotation

    .line 200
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
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;",
            ">;"
        }
    .end annotation

    .line 200
    invoke-super {p0}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public bridge getOrDefault(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;
    .locals 1
    .param p1, "p0"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;
    .param p2, "p1"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;

    .line 200
    invoke-super {p0, p1, p2}, Ljava/util/LinkedHashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;

    return-object v0
.end method

.method public final bridge getOrDefault(Ljava/lang/Object;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;
    .locals 1
    .param p1, "key"    # Ljava/lang/Object;
    .param p2, "defaultValue"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;

    .line 200
    instance-of v0, p1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;

    if-nez v0, :cond_0

    return-object p2

    :cond_0
    move-object v0, p1

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;

    invoke-virtual {p0, v0, p2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$staticCompositeNpcSprites$1;->getOrDefault(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;

    move-result-object v0

    return-object v0
.end method

.method public final bridge synthetic getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .param p1, "key"    # Ljava/lang/Object;
    .param p2, "defaultValue"    # Ljava/lang/Object;

    .line 200
    instance-of v0, p1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;

    if-nez v0, :cond_0

    return-object p2

    :cond_0
    move-object v0, p1

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;

    move-object v1, p2

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;

    invoke-virtual {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$staticCompositeNpcSprites$1;->getOrDefault(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;

    move-result-object v0

    return-object v0
.end method

.method public bridge getSize()I
    .locals 1

    .line 200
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
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;",
            ">;"
        }
    .end annotation

    .line 200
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
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;",
            ">;"
        }
    .end annotation

    .line 200
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$staticCompositeNpcSprites$1;->getKeys()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public bridge remove(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;
    .locals 1
    .param p1, "p0"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;

    .line 200
    invoke-super {p0, p1}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;

    return-object v0
.end method

.method public final bridge remove(Ljava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;
    .locals 1
    .param p1, "key"    # Ljava/lang/Object;

    .line 200
    instance-of v0, p1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    move-object v0, p1

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$staticCompositeNpcSprites$1;->remove(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;

    move-result-object v0

    return-object v0
.end method

.method public final bridge synthetic remove(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "key"    # Ljava/lang/Object;

    .line 200
    instance-of v0, p1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    move-object v0, p1

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$staticCompositeNpcSprites$1;->remove(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;

    move-result-object v0

    return-object v0
.end method

.method public bridge remove(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;)Z
    .locals 1
    .param p1, "p0"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;
    .param p2, "p1"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;

    .line 200
    invoke-super {p0, p1, p2}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public final bridge remove(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 2
    .param p1, "key"    # Ljava/lang/Object;
    .param p2, "value"    # Ljava/lang/Object;

    .line 200
    instance-of v0, p1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    instance-of v0, p2, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;

    if-nez v0, :cond_1

    return v1

    :cond_1
    move-object v0, p1

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;

    move-object v1, p2

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;

    invoke-virtual {p0, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$staticCompositeNpcSprites$1;->remove(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;)Z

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
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticCompositeRenderKey;",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;",
            ">;)Z"
        }
    .end annotation

    .line 203
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$staticCompositeNpcSprites$1;->size()I

    move-result v0

    const/16 v1, 0x40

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

    .line 200
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$staticCompositeNpcSprites$1;->getSize()I

    move-result v0

    return v0
.end method

.method public final bridge values()Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$RenderedActor;",
            ">;"
        }
    .end annotation

    .line 200
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$staticCompositeNpcSprites$1;->getValues()Ljava/util/Collection;

    move-result-object v0

    return-object v0
.end method
