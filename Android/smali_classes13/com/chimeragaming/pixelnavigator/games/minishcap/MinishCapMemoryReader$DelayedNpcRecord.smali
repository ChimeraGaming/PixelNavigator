.class final Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;
.super Ljava/lang/Object;
.source "MinishCapMemoryReader.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "DelayedNpcRecord"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0019\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B?\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0003\u0012\u0006\u0010\u0008\u001a\u00020\u0003\u0012\u0006\u0010\t\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\n\u0010\u000bJ\t\u0010\u0014\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0015\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0016\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0017\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0018\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0019\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001a\u001a\u00020\u0003H\u00c6\u0003JO\u0010\u001b\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u00032\u0008\u0008\u0002\u0010\t\u001a\u00020\u0003H\u00c6\u0001J\u0013\u0010\u001c\u001a\u00020\u001d2\u0008\u0010\u001e\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001f\u001a\u00020\u0003H\u00d6\u0001J\t\u0010 \u001a\u00020!H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\rR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\rR\u0011\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\rR\u0011\u0010\u0007\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\rR\u0011\u0010\u0008\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\rR\u0011\u0010\t\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\r\u00a8\u0006\""
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;",
        "",
        "index",
        "",
        "id",
        "type",
        "type2",
        "x",
        "y",
        "timer",
        "<init>",
        "(IIIIIII)V",
        "getIndex",
        "()I",
        "getId",
        "getType",
        "getType2",
        "getX",
        "getY",
        "getTimer",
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
.field private final id:I

.field private final index:I

.field private final timer:I

.field private final type:I

.field private final type2:I

.field private final x:I

.field private final y:I


# direct methods
.method public constructor <init>(IIIIIII)V
    .locals 0
    .param p1, "index"    # I
    .param p2, "id"    # I
    .param p3, "type"    # I
    .param p4, "type2"    # I
    .param p5, "x"    # I
    .param p6, "y"    # I
    .param p7, "timer"    # I

    .line 103
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 104
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->index:I

    .line 105
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->id:I

    .line 106
    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->type:I

    .line 107
    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->type2:I

    .line 108
    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->x:I

    .line 109
    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->y:I

    .line 110
    iput p7, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->timer:I

    .line 103
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;IIIIIIIILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;
    .locals 5

    and-int/lit8 p9, p8, 0x1

    if-eqz p9, :cond_0

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->index:I

    :cond_0
    and-int/lit8 p9, p8, 0x2

    if-eqz p9, :cond_1

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->id:I

    :cond_1
    move p9, p2

    and-int/lit8 p2, p8, 0x4

    if-eqz p2, :cond_2

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->type:I

    :cond_2
    move v0, p3

    and-int/lit8 p2, p8, 0x8

    if-eqz p2, :cond_3

    iget p4, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->type2:I

    :cond_3
    move v1, p4

    and-int/lit8 p2, p8, 0x10

    if-eqz p2, :cond_4

    iget p5, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->x:I

    :cond_4
    move v2, p5

    and-int/lit8 p2, p8, 0x20

    if-eqz p2, :cond_5

    iget p6, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->y:I

    :cond_5
    move v3, p6

    and-int/lit8 p2, p8, 0x40

    if-eqz p2, :cond_6

    iget p7, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->timer:I

    :cond_6
    move v4, p7

    move-object p2, p0

    move p3, p1

    move p4, p9

    move p5, v0

    move p6, v1

    move p7, v2

    move p8, v3

    move p9, v4

    invoke-virtual/range {p2 .. p9}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->copy(IIIIIII)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->index:I

    return v0
.end method

.method public final component2()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->id:I

    return v0
.end method

.method public final component3()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->type:I

    return v0
.end method

.method public final component4()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->type2:I

    return v0
.end method

.method public final component5()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->x:I

    return v0
.end method

.method public final component6()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->y:I

    return v0
.end method

.method public final component7()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->timer:I

    return v0
.end method

.method public final copy(IIIIIII)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;
    .locals 9

    new-instance v8, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;

    move-object v0, v8

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    move/from16 v7, p7

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;-><init>(IIIIIII)V

    return-object v8
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->index:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->index:I

    if-eq v3, v4, :cond_2

    return v2

    :cond_2
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->id:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->id:I

    if-eq v3, v4, :cond_3

    return v2

    :cond_3
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->type:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->type:I

    if-eq v3, v4, :cond_4

    return v2

    :cond_4
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->type2:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->type2:I

    if-eq v3, v4, :cond_5

    return v2

    :cond_5
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->x:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->x:I

    if-eq v3, v4, :cond_6

    return v2

    :cond_6
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->y:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->y:I

    if-eq v3, v4, :cond_7

    return v2

    :cond_7
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->timer:I

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->timer:I

    if-eq v3, v1, :cond_8

    return v2

    :cond_8
    return v0
.end method

.method public final getId()I
    .locals 1

    .line 105
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->id:I

    return v0
.end method

.method public final getIndex()I
    .locals 1

    .line 104
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->index:I

    return v0
.end method

.method public final getTimer()I
    .locals 1

    .line 110
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->timer:I

    return v0
.end method

.method public final getType()I
    .locals 1

    .line 106
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->type:I

    return v0
.end method

.method public final getType2()I
    .locals 1

    .line 107
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->type2:I

    return v0
.end method

.method public final getX()I
    .locals 1

    .line 108
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->x:I

    return v0
.end method

.method public final getY()I
    .locals 1

    .line 109
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->y:I

    return v0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->index:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->id:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->type:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->type2:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->x:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->y:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->timer:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 9

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->index:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->id:I

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->type:I

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->type2:I

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->x:I

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->y:I

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;->timer:I

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "DelayedNpcRecord(index="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, ", id="

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", type="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", type2="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", x="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", y="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", timer="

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
