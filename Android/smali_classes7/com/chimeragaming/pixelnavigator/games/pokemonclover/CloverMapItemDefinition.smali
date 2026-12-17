.class public final Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;
.super Ljava/lang/Object;
.source "CloverMapItemCatalog.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0019\n\u0002\u0010\u000b\n\u0002\u0008\u0004\u0008\u0086\u0008\u0018\u00002\u00020\u0001B?\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\u0006\u0010\u0007\u001a\u00020\u0005\u0012\u0006\u0010\u0008\u001a\u00020\u0003\u0012\u0006\u0010\t\u001a\u00020\u0005\u0012\u0006\u0010\n\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u000b\u0010\u000cJ\t\u0010\u0016\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0017\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0018\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0019\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u001a\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001b\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u001c\u001a\u00020\u0005H\u00c6\u0003JO\u0010\u001d\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u00032\u0008\u0008\u0002\u0010\t\u001a\u00020\u00052\u0008\u0008\u0002\u0010\n\u001a\u00020\u0005H\u00c6\u0001J\u0013\u0010\u001e\u001a\u00020\u001f2\u0008\u0010 \u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010!\u001a\u00020\u0005H\u00d6\u0001J\t\u0010\"\u001a\u00020\u0003H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u0011\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0010R\u0011\u0010\u0007\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0010R\u0011\u0010\u0008\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u000eR\u0011\u0010\t\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0010R\u0011\u0010\n\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0015\u0010\u0010\u00a8\u0006#"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;",
        "",
        "kind",
        "",
        "x",
        "",
        "y",
        "itemId",
        "name",
        "flag",
        "hiddenId",
        "<init>",
        "(Ljava/lang/String;IIILjava/lang/String;II)V",
        "getKind",
        "()Ljava/lang/String;",
        "getX",
        "()I",
        "getY",
        "getItemId",
        "getName",
        "getFlag",
        "getHiddenId",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "component7",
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
.field private final flag:I

.field private final hiddenId:I

.field private final itemId:I

.field private final kind:Ljava/lang/String;

.field private final name:Ljava/lang/String;

.field private final x:I

.field private final y:I


# direct methods
.method public constructor <init>(Ljava/lang/String;IIILjava/lang/String;II)V
    .locals 1
    .param p1, "kind"    # Ljava/lang/String;
    .param p2, "x"    # I
    .param p3, "y"    # I
    .param p4, "itemId"    # I
    .param p5, "name"    # Ljava/lang/String;
    .param p6, "flag"    # I
    .param p7, "hiddenId"    # I

    const-string v0, "kind"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "name"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->kind:Ljava/lang/String;

    .line 8
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->x:I

    .line 9
    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->y:I

    .line 10
    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->itemId:I

    .line 11
    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->name:Ljava/lang/String;

    .line 12
    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->flag:I

    .line 13
    iput p7, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->hiddenId:I

    .line 6
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;Ljava/lang/String;IIILjava/lang/String;IIILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;
    .locals 5

    and-int/lit8 p9, p8, 0x1

    if-eqz p9, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->kind:Ljava/lang/String;

    :cond_0
    and-int/lit8 p9, p8, 0x2

    if-eqz p9, :cond_1

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->x:I

    :cond_1
    move p9, p2

    and-int/lit8 p2, p8, 0x4

    if-eqz p2, :cond_2

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->y:I

    :cond_2
    move v0, p3

    and-int/lit8 p2, p8, 0x8

    if-eqz p2, :cond_3

    iget p4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->itemId:I

    :cond_3
    move v1, p4

    and-int/lit8 p2, p8, 0x10

    if-eqz p2, :cond_4

    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->name:Ljava/lang/String;

    :cond_4
    move-object v2, p5

    and-int/lit8 p2, p8, 0x20

    if-eqz p2, :cond_5

    iget p6, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->flag:I

    :cond_5
    move v3, p6

    and-int/lit8 p2, p8, 0x40

    if-eqz p2, :cond_6

    iget p7, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->hiddenId:I

    :cond_6
    move v4, p7

    move-object p2, p0

    move-object p3, p1

    move p4, p9

    move p5, v0

    move p6, v1

    move-object p7, v2

    move p8, v3

    move p9, v4

    invoke-virtual/range {p2 .. p9}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->copy(Ljava/lang/String;IIILjava/lang/String;II)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->kind:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->x:I

    return v0
.end method

.method public final component3()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->y:I

    return v0
.end method

.method public final component4()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->itemId:I

    return v0
.end method

.method public final component5()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final component6()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->flag:I

    return v0
.end method

.method public final component7()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->hiddenId:I

    return v0
.end method

.method public final copy(Ljava/lang/String;IIILjava/lang/String;II)Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;
    .locals 11

    const-string v0, "kind"

    move-object v9, p1

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "name"

    move-object/from16 v10, p5

    invoke-static {v10, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;

    move-object v1, v0

    move-object v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move-object/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    invoke-direct/range {v1 .. v8}, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;-><init>(Ljava/lang/String;IIILjava/lang/String;II)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->kind:Ljava/lang/String;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->kind:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    return v2

    :cond_2
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->x:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->x:I

    if-eq v3, v4, :cond_3

    return v2

    :cond_3
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->y:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->y:I

    if-eq v3, v4, :cond_4

    return v2

    :cond_4
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->itemId:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->itemId:I

    if-eq v3, v4, :cond_5

    return v2

    :cond_5
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->name:Ljava/lang/String;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->name:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6

    return v2

    :cond_6
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->flag:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->flag:I

    if-eq v3, v4, :cond_7

    return v2

    :cond_7
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->hiddenId:I

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->hiddenId:I

    if-eq v3, v1, :cond_8

    return v2

    :cond_8
    return v0
.end method

.method public final getFlag()I
    .locals 1

    .line 12
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->flag:I

    return v0
.end method

.method public final getHiddenId()I
    .locals 1

    .line 13
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->hiddenId:I

    return v0
.end method

.method public final getItemId()I
    .locals 1

    .line 10
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->itemId:I

    return v0
.end method

.method public final getKind()Ljava/lang/String;
    .locals 1

    .line 7
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->kind:Ljava/lang/String;

    return-object v0
.end method

.method public final getName()Ljava/lang/String;
    .locals 1

    .line 11
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final getX()I
    .locals 1

    .line 8
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->x:I

    return v0
.end method

.method public final getY()I
    .locals 1

    .line 9
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->y:I

    return v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->kind:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->x:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->y:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->itemId:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->name:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->flag:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->hiddenId:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 9

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->kind:Ljava/lang/String;

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->x:I

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->y:I

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->itemId:I

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->name:Ljava/lang/String;

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->flag:I

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/games/pokemonclover/CloverMapItemDefinition;->hiddenId:I

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "CloverMapItemDefinition(kind="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, ", x="

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", y="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", itemId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", name="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", flag="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", hiddenId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
