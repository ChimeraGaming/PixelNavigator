.class public final Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;
.super Ljava/lang/Object;
.source "BattleDexPanel.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0004\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u001a\u0008\u0086\u0008\u0018\u00002\u00020\u0001BA\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0003\u0012\u0006\u0010\u0008\u001a\u00020\u0003\u0012\u0006\u0010\t\u001a\u00020\n\u0012\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u000c\u00a2\u0006\u0004\u0008\r\u0010\u000eJ\t\u0010\u001a\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001b\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u001c\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001d\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001e\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001f\u001a\u00020\nH\u00c6\u0003J\u000b\u0010 \u001a\u0004\u0018\u00010\u000cH\u00c6\u0003JQ\u0010!\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u00032\u0008\u0008\u0002\u0010\t\u001a\u00020\n2\n\u0008\u0002\u0010\u000b\u001a\u0004\u0018\u00010\u000cH\u00c6\u0001J\u0013\u0010\"\u001a\u00020\n2\u0008\u0010#\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010$\u001a\u00020\u0003H\u00d6\u0001J\t\u0010%\u001a\u00020\u0005H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012R\u0011\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0010R\u0011\u0010\u0007\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0010R\u0011\u0010\u0008\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0015\u0010\u0010R\u0011\u0010\t\u001a\u00020\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0016\u0010\u0017R\u0013\u0010\u000b\u001a\u0004\u0018\u00010\u000c\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0018\u0010\u0019\u00a8\u0006&"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;",
        "",
        "species",
        "",
        "name",
        "",
        "type1",
        "type2",
        "level",
        "caught",
        "",
        "sprite",
        "Landroid/graphics/Bitmap;",
        "<init>",
        "(ILjava/lang/String;IIIZLandroid/graphics/Bitmap;)V",
        "getSpecies",
        "()I",
        "getName",
        "()Ljava/lang/String;",
        "getType1",
        "getType2",
        "getLevel",
        "getCaught",
        "()Z",
        "getSprite",
        "()Landroid/graphics/Bitmap;",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "component7",
        "copy",
        "equals",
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
.field private final caught:Z

.field private final level:I

.field private final name:Ljava/lang/String;

.field private final species:I

.field private final sprite:Landroid/graphics/Bitmap;

.field private final type1:I

.field private final type2:I


# direct methods
.method public constructor <init>(ILjava/lang/String;IIIZLandroid/graphics/Bitmap;)V
    .locals 1
    .param p1, "species"    # I
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "type1"    # I
    .param p4, "type2"    # I
    .param p5, "level"    # I
    .param p6, "caught"    # Z
    .param p7, "sprite"    # Landroid/graphics/Bitmap;

    const-string v0, "name"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->species:I

    .line 15
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->name:Ljava/lang/String;

    .line 16
    iput p3, p0, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->type1:I

    .line 17
    iput p4, p0, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->type2:I

    .line 18
    iput p5, p0, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->level:I

    .line 19
    iput-boolean p6, p0, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->caught:Z

    .line 20
    iput-object p7, p0, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->sprite:Landroid/graphics/Bitmap;

    .line 13
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;ILjava/lang/String;IIIZLandroid/graphics/Bitmap;ILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;
    .locals 5

    and-int/lit8 p9, p8, 0x1

    if-eqz p9, :cond_0

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->species:I

    :cond_0
    and-int/lit8 p9, p8, 0x2

    if-eqz p9, :cond_1

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->name:Ljava/lang/String;

    :cond_1
    move-object p9, p2

    and-int/lit8 p2, p8, 0x4

    if-eqz p2, :cond_2

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->type1:I

    :cond_2
    move v0, p3

    and-int/lit8 p2, p8, 0x8

    if-eqz p2, :cond_3

    iget p4, p0, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->type2:I

    :cond_3
    move v1, p4

    and-int/lit8 p2, p8, 0x10

    if-eqz p2, :cond_4

    iget p5, p0, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->level:I

    :cond_4
    move v2, p5

    and-int/lit8 p2, p8, 0x20

    if-eqz p2, :cond_5

    iget-boolean p6, p0, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->caught:Z

    :cond_5
    move v3, p6

    and-int/lit8 p2, p8, 0x40

    if-eqz p2, :cond_6

    iget-object p7, p0, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->sprite:Landroid/graphics/Bitmap;

    :cond_6
    move-object v4, p7

    move-object p2, p0

    move p3, p1

    move-object p4, p9

    move p5, v0

    move p6, v1

    move p7, v2

    move p8, v3

    move-object p9, v4

    invoke-virtual/range {p2 .. p9}, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->copy(ILjava/lang/String;IIIZLandroid/graphics/Bitmap;)Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->species:I

    return v0
.end method

.method public final component2()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->type1:I

    return v0
.end method

.method public final component4()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->type2:I

    return v0
.end method

.method public final component5()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->level:I

    return v0
.end method

.method public final component6()Z
    .locals 1

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->caught:Z

    return v0
.end method

.method public final component7()Landroid/graphics/Bitmap;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->sprite:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public final copy(ILjava/lang/String;IIIZLandroid/graphics/Bitmap;)Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;
    .locals 10

    const-string v0, "name"

    move-object v9, p2

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;

    move-object v1, v0

    move v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move/from16 v7, p6

    move-object/from16 v8, p7

    invoke-direct/range {v1 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;-><init>(ILjava/lang/String;IIIZLandroid/graphics/Bitmap;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->species:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->species:I

    if-eq v3, v4, :cond_2

    return v2

    :cond_2
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->name:Ljava/lang/String;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->name:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    return v2

    :cond_3
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->type1:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->type1:I

    if-eq v3, v4, :cond_4

    return v2

    :cond_4
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->type2:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->type2:I

    if-eq v3, v4, :cond_5

    return v2

    :cond_5
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->level:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->level:I

    if-eq v3, v4, :cond_6

    return v2

    :cond_6
    iget-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->caught:Z

    iget-boolean v4, v1, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->caught:Z

    if-eq v3, v4, :cond_7

    return v2

    :cond_7
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->sprite:Landroid/graphics/Bitmap;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->sprite:Landroid/graphics/Bitmap;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    return v2

    :cond_8
    return v0
.end method

.method public final getCaught()Z
    .locals 1

    .line 19
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->caught:Z

    return v0
.end method

.method public final getLevel()I
    .locals 1

    .line 18
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->level:I

    return v0
.end method

.method public final getName()Ljava/lang/String;
    .locals 1

    .line 15
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final getSpecies()I
    .locals 1

    .line 14
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->species:I

    return v0
.end method

.method public final getSprite()Landroid/graphics/Bitmap;
    .locals 1

    .line 20
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->sprite:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public final getType1()I
    .locals 1

    .line 16
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->type1:I

    return v0
.end method

.method public final getType2()I
    .locals 1

    .line 17
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->type2:I

    return v0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->species:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->name:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->type1:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->type2:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->level:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->caught:Z

    invoke-static {v2}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->sprite:Landroid/graphics/Bitmap;

    if-nez v2, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->sprite:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->hashCode()I

    move-result v2

    :goto_0
    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 9

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->species:I

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->name:Ljava/lang/String;

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->type1:I

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->type2:I

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->level:I

    iget-boolean v5, p0, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->caught:Z

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/ui/BattleDexEntry;->sprite:Landroid/graphics/Bitmap;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "BattleDexEntry(species="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, ", name="

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", type1="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", type2="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", level="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", caught="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", sprite="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
