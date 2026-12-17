.class public final Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$read$$inlined$thenBy$2;
.super Ljava/lang/Object;
.source "Comparisons.kt"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader;->read(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverLocation;Ljava/lang/Integer;Z)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Comparator;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nComparisons.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Comparisons.kt\nkotlin/comparisons/ComparisonsKt__ComparisonsKt$thenBy$1\n+ 2 GbaOverworldSceneReader.kt\ncom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader\n*L\n1#1,145:1\n474#2:146\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0007\u0010\u0000\u001a\u00020\u0001\"\u0004\u0008\u0000\u0010\u00022\u000e\u0010\u0003\u001a\n \u0004*\u0004\u0018\u0001H\u0002H\u00022\u000e\u0010\u0005\u001a\n \u0004*\u0004\u0018\u0001H\u0002H\u0002H\n\u00a2\u0006\u0004\u0008\u0006\u0010\u0007\u00a8\u0006\u0008"
    }
    d2 = {
        "<anonymous>",
        "",
        "T",
        "a",
        "kotlin.jvm.PlatformType",
        "b",
        "compare",
        "(Ljava/lang/Object;Ljava/lang/Object;)I",
        "kotlin/comparisons/ComparisonsKt__ComparisonsKt$thenBy$1"
    }
    k = 0x3
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $this_thenBy:Ljava/util/Comparator;


# direct methods
.method public constructor <init>(Ljava/util/Comparator;)V
    .locals 0

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$read$$inlined$thenBy$2;->$this_thenBy:Ljava/util/Comparator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 7
    .param p1, "a"    # Ljava/lang/Object;
    .param p2, "b"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;)I"
        }
    .end annotation

    .line 144
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaOverworldSceneReader$read$$inlined$thenBy$2;->$this_thenBy:Ljava/util/Comparator;

    invoke-interface {v0, p1, p2}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v0

    .line 145
    .local v0, "previousCompare":I
    if-eqz v0, :cond_0

    move v1, v0

    goto :goto_2

    :cond_0
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    .local v1, "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    const/4 v2, 0x0

    .line 146
    .local v2, "$i$a$-thenBy-GbaOverworldSceneReader$read$13":I
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->isPlayer()Z

    move-result v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v3, :cond_1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    goto :goto_0

    :cond_1
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    :goto_0
    check-cast v3, Ljava/lang/Comparable;

    .line 145
    .end local v1    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    .end local v2    # "$i$a$-thenBy-GbaOverworldSceneReader$read$13":I
    move-object v1, p2

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    .restart local v1    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    const/4 v2, 0x0

    .line 146
    .restart local v2    # "$i$a$-thenBy-GbaOverworldSceneReader$read$13":I
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;->isPlayer()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    goto :goto_1

    :cond_2
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    :goto_1
    check-cast v4, Ljava/lang/Comparable;

    .line 145
    .end local v1    # "it":Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;
    .end local v2    # "$i$a$-thenBy-GbaOverworldSceneReader$read$13":I
    invoke-static {v3, v4}, Lkotlin/comparisons/ComparisonsKt;->compareValues(Ljava/lang/Comparable;Ljava/lang/Comparable;)I

    move-result v1

    :goto_2
    return v1
.end method
