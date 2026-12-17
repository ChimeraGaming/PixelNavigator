.class final Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;
.super Ljava/lang/Object;
.source "EmeraldRogueRuntimeMapReader.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "MapDefinition"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0004\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0013\n\u0002\u0010\u000b\n\u0002\u0008\u0004\u0008\u0082\u0008\u0018\u00002\u00020\u0001B9\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0008\u0012\u0008\u0010\t\u001a\u0004\u0018\u00010\n\u00a2\u0006\u0004\u0008\u000b\u0010\u000cJ\t\u0010\u0016\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0017\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0018\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0019\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001a\u001a\u00020\u0008H\u00c6\u0003J\u000b\u0010\u001b\u001a\u0004\u0018\u00010\nH\u00c6\u0003JG\u0010\u001c\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00082\n\u0008\u0002\u0010\t\u001a\u0004\u0018\u00010\nH\u00c6\u0001J\u0013\u0010\u001d\u001a\u00020\u001e2\u0008\u0010\u001f\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010 \u001a\u00020\u0003H\u00d6\u0001J\t\u0010!\u001a\u00020\u0008H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u000eR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u000eR\u0011\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u000eR\u0011\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013R\u0013\u0010\t\u001a\u0004\u0018\u00010\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0015\u00a8\u0006\""
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;",
        "",
        "group",
        "",
        "map",
        "width",
        "height",
        "atlas",
        "",
        "atlasVariants",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$AtlasVariants;",
        "<init>",
        "(IIIILjava/lang/String;Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$AtlasVariants;)V",
        "getGroup",
        "()I",
        "getMap",
        "getWidth",
        "getHeight",
        "getAtlas",
        "()Ljava/lang/String;",
        "getAtlasVariants",
        "()Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$AtlasVariants;",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "copy",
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

.field private final atlasVariants:Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$AtlasVariants;

.field private final group:I

.field private final height:I

.field private final map:I

.field private final width:I


# direct methods
.method public constructor <init>(IIIILjava/lang/String;Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$AtlasVariants;)V
    .locals 1
    .param p1, "group"    # I
    .param p2, "map"    # I
    .param p3, "width"    # I
    .param p4, "height"    # I
    .param p5, "atlas"    # Ljava/lang/String;
    .param p6, "atlasVariants"    # Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$AtlasVariants;

    const-string v0, "atlas"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->group:I

    .line 23
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->map:I

    .line 24
    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->width:I

    .line 25
    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->height:I

    .line 26
    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->atlas:Ljava/lang/String;

    .line 27
    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->atlasVariants:Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$AtlasVariants;

    .line 21
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;IIIILjava/lang/String;Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$AtlasVariants;ILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;
    .locals 4

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_0

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->group:I

    :cond_0
    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_1

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->map:I

    :cond_1
    move p8, p2

    and-int/lit8 p2, p7, 0x4

    if-eqz p2, :cond_2

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->width:I

    :cond_2
    move v0, p3

    and-int/lit8 p2, p7, 0x8

    if-eqz p2, :cond_3

    iget p4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->height:I

    :cond_3
    move v1, p4

    and-int/lit8 p2, p7, 0x10

    if-eqz p2, :cond_4

    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->atlas:Ljava/lang/String;

    :cond_4
    move-object v2, p5

    and-int/lit8 p2, p7, 0x20

    if-eqz p2, :cond_5

    iget-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->atlasVariants:Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$AtlasVariants;

    :cond_5
    move-object v3, p6

    move-object p2, p0

    move p3, p1

    move p4, p8

    move p5, v0

    move p6, v1

    move-object p7, v2

    move-object p8, v3

    invoke-virtual/range {p2 .. p8}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->copy(IIIILjava/lang/String;Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$AtlasVariants;)Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->group:I

    return v0
.end method

.method public final component2()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->map:I

    return v0
.end method

.method public final component3()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->width:I

    return v0
.end method

.method public final component4()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->height:I

    return v0
.end method

.method public final component5()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->atlas:Ljava/lang/String;

    return-object v0
.end method

.method public final component6()Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$AtlasVariants;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->atlasVariants:Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$AtlasVariants;

    return-object v0
.end method

.method public final copy(IIIILjava/lang/String;Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$AtlasVariants;)Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;
    .locals 8

    const-string v0, "atlas"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;

    move-object v1, v0

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move-object v6, p5

    move-object v7, p6

    invoke-direct/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;-><init>(IIIILjava/lang/String;Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$AtlasVariants;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->group:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->group:I

    if-eq v3, v4, :cond_2

    return v2

    :cond_2
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->map:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->map:I

    if-eq v3, v4, :cond_3

    return v2

    :cond_3
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->width:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->width:I

    if-eq v3, v4, :cond_4

    return v2

    :cond_4
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->height:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->height:I

    if-eq v3, v4, :cond_5

    return v2

    :cond_5
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->atlas:Ljava/lang/String;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->atlas:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6

    return v2

    :cond_6
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->atlasVariants:Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$AtlasVariants;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->atlasVariants:Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$AtlasVariants;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    return v2

    :cond_7
    return v0
.end method

.method public final getAtlas()Ljava/lang/String;
    .locals 1

    .line 26
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->atlas:Ljava/lang/String;

    return-object v0
.end method

.method public final getAtlasVariants()Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$AtlasVariants;
    .locals 1

    .line 27
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->atlasVariants:Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$AtlasVariants;

    return-object v0
.end method

.method public final getGroup()I
    .locals 1

    .line 22
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->group:I

    return v0
.end method

.method public final getHeight()I
    .locals 1

    .line 25
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->height:I

    return v0
.end method

.method public final getMap()I
    .locals 1

    .line 23
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->map:I

    return v0
.end method

.method public final getWidth()I
    .locals 1

    .line 24
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->width:I

    return v0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->group:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->map:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->width:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->height:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->atlas:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->atlasVariants:Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$AtlasVariants;

    if-nez v2, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->atlasVariants:Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$AtlasVariants;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$AtlasVariants;->hashCode()I

    move-result v2

    :goto_0
    add-int/2addr v1, v2

    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 8

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->group:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->map:I

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->width:I

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->height:I

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->atlas:Ljava/lang/String;

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$MapDefinition;->atlasVariants:Lcom/chimeragaming/pixelnavigator/games/pokemonemeraldrogue/EmeraldRogueRuntimeMapReader$AtlasVariants;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "MapDefinition(group="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, ", map="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", width="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", height="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", atlas="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", atlasVariants="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
