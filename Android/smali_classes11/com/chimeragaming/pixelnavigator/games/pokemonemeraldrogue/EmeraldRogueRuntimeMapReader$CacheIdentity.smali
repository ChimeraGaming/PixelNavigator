.class final Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$CacheIdentity;
.super Ljava/lang/Object;
.source "EmeraldRogueRuntimeMapReader.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CacheIdentity"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0012\n\u0002\u0010\u000b\n\u0002\u0008\u0004\u0008\u0082\u0008\u0018\u00002\u00020\u0001B)\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\t\u0010\u0012\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0013\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0014\u001a\u00020\u0006H\u00c6\u0003J\u0010\u0010\u0015\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003\u00a2\u0006\u0002\u0010\u0010J8\u0010\u0016\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00062\n\u0008\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0003H\u00c6\u0001\u00a2\u0006\u0002\u0010\u0017J\u0013\u0010\u0018\u001a\u00020\u00192\u0008\u0010\u001a\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001b\u001a\u00020\u0003H\u00d6\u0001J\t\u0010\u001c\u001a\u00020\u0006H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\u000bR\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0015\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\n\n\u0002\u0010\u0011\u001a\u0004\u0008\u000f\u0010\u0010\u00a8\u0006\u001d"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$CacheIdentity;",
        "",
        "group",
        "",
        "map",
        "atlas",
        "",
        "selectorValue",
        "<init>",
        "(IILjava/lang/String;Ljava/lang/Integer;)V",
        "getGroup",
        "()I",
        "getMap",
        "getAtlas",
        "()Ljava/lang/String;",
        "getSelectorValue",
        "()Ljava/lang/Integer;",
        "Ljava/lang/Integer;",
        "component1",
        "component2",
        "component3",
        "component4",
        "copy",
        "(IILjava/lang/String;Ljava/lang/Integer;)Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$CacheIdentity;",
        "equals",
        "",
        "other",
        "hashCode",
        "toString",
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
.field private final atlas:Ljava/lang/String;

.field private final group:I

.field private final map:I

.field private final selectorValue:Ljava/lang/Integer;


# direct methods
.method public constructor <init>(IILjava/lang/String;Ljava/lang/Integer;)V
    .locals 1
    .param p1, "group"    # I
    .param p2, "map"    # I
    .param p3, "atlas"    # Ljava/lang/String;
    .param p4, "selectorValue"    # Ljava/lang/Integer;

    const-string v0, "atlas"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$CacheIdentity;->group:I

    .line 45
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$CacheIdentity;->map:I

    .line 46
    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$CacheIdentity;->atlas:Ljava/lang/String;

    .line 47
    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$CacheIdentity;->selectorValue:Ljava/lang/Integer;

    .line 43
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$CacheIdentity;IILjava/lang/String;Ljava/lang/Integer;ILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$CacheIdentity;
    .locals 0

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$CacheIdentity;->group:I

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$CacheIdentity;->map:I

    :cond_1
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_2

    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$CacheIdentity;->atlas:Ljava/lang/String;

    :cond_2
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_3

    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$CacheIdentity;->selectorValue:Ljava/lang/Integer;

    :cond_3
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$CacheIdentity;->copy(IILjava/lang/String;Ljava/lang/Integer;)Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$CacheIdentity;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$CacheIdentity;->group:I

    return v0
.end method

.method public final component2()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$CacheIdentity;->map:I

    return v0
.end method

.method public final component3()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$CacheIdentity;->atlas:Ljava/lang/String;

    return-object v0
.end method

.method public final component4()Ljava/lang/Integer;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$CacheIdentity;->selectorValue:Ljava/lang/Integer;

    return-object v0
.end method

.method public final copy(IILjava/lang/String;Ljava/lang/Integer;)Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$CacheIdentity;
    .locals 1

    const-string v0, "atlas"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$CacheIdentity;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$CacheIdentity;-><init>(IILjava/lang/String;Ljava/lang/Integer;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$CacheIdentity;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$CacheIdentity;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$CacheIdentity;->group:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$CacheIdentity;->group:I

    if-eq v3, v4, :cond_2

    return v2

    :cond_2
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$CacheIdentity;->map:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$CacheIdentity;->map:I

    if-eq v3, v4, :cond_3

    return v2

    :cond_3
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$CacheIdentity;->atlas:Ljava/lang/String;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$CacheIdentity;->atlas:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    return v2

    :cond_4
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$CacheIdentity;->selectorValue:Ljava/lang/Integer;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$CacheIdentity;->selectorValue:Ljava/lang/Integer;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getAtlas()Ljava/lang/String;
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$CacheIdentity;->atlas:Ljava/lang/String;

    return-object v0
.end method

.method public final getGroup()I
    .locals 1

    .line 44
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$CacheIdentity;->group:I

    return v0
.end method

.method public final getMap()I
    .locals 1

    .line 45
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$CacheIdentity;->map:I

    return v0
.end method

.method public final getSelectorValue()Ljava/lang/Integer;
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$CacheIdentity;->selectorValue:Ljava/lang/Integer;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$CacheIdentity;->group:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$CacheIdentity;->map:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$CacheIdentity;->atlas:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$CacheIdentity;->selectorValue:Ljava/lang/Integer;

    if-nez v2, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$CacheIdentity;->selectorValue:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_0
    add-int/2addr v1, v2

    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$CacheIdentity;->group:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$CacheIdentity;->map:I

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$CacheIdentity;->atlas:Ljava/lang/String;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$CacheIdentity;->selectorValue:Ljava/lang/Integer;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "CacheIdentity(group="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ", map="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", atlas="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", selectorValue="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
