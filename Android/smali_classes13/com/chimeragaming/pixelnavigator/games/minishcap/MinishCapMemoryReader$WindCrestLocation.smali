.class final Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;
.super Ljava/lang/Object;
.source "MinishCapMemoryReader.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "WindCrestLocation"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0002\u0008\u0018\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B9\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\u0003\u0012\u0006\u0010\u0008\u001a\u00020\u0003\u0012\u0006\u0010\t\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\n\u0010\u000bJ\t\u0010\u0016\u001a\u00020\u0003H\u00c6\u0003J\u0010\u0010\u0017\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003\u00a2\u0006\u0002\u0010\u000fJ\t\u0010\u0018\u001a\u00020\u0006H\u00c6\u0003J\t\u0010\u0019\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001a\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001b\u001a\u00020\u0003H\u00c6\u0003JL\u0010\u001c\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00062\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u00032\u0008\u0008\u0002\u0010\t\u001a\u00020\u0003H\u00c6\u0001\u00a2\u0006\u0002\u0010\u001dJ\u0013\u0010\u001e\u001a\u00020\u001f2\u0008\u0010 \u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010!\u001a\u00020\u0003H\u00d6\u0001J\t\u0010\"\u001a\u00020#H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0015\u0010\u0004\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\n\n\u0002\u0010\u0010\u001a\u0004\u0008\u000e\u0010\u000fR\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012R\u0011\u0010\u0007\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\rR\u0011\u0010\u0008\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\rR\u0011\u0010\t\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0015\u0010\r\u00a8\u0006$"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;",
        "",
        "area",
        "",
        "room",
        "entityAddress",
        "",
        "crest",
        "x",
        "y",
        "<init>",
        "(ILjava/lang/Integer;JIII)V",
        "getArea",
        "()I",
        "getRoom",
        "()Ljava/lang/Integer;",
        "Ljava/lang/Integer;",
        "getEntityAddress",
        "()J",
        "getCrest",
        "getX",
        "getY",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "copy",
        "(ILjava/lang/Integer;JIII)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;",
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
.field private final area:I

.field private final crest:I

.field private final entityAddress:J

.field private final room:Ljava/lang/Integer;

.field private final x:I

.field private final y:I


# direct methods
.method public constructor <init>(ILjava/lang/Integer;JIII)V
    .locals 0
    .param p1, "area"    # I
    .param p2, "room"    # Ljava/lang/Integer;
    .param p3, "entityAddress"    # J
    .param p5, "crest"    # I
    .param p6, "x"    # I
    .param p7, "y"    # I

    .line 93
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 94
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->area:I

    .line 95
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->room:Ljava/lang/Integer;

    .line 97
    iput-wide p3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->entityAddress:J

    .line 98
    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->crest:I

    .line 99
    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->x:I

    .line 100
    iput p7, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->y:I

    .line 93
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;ILjava/lang/Integer;JIIIILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;
    .locals 5

    and-int/lit8 p9, p8, 0x1

    if-eqz p9, :cond_0

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->area:I

    :cond_0
    and-int/lit8 p9, p8, 0x2

    if-eqz p9, :cond_1

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->room:Ljava/lang/Integer;

    :cond_1
    move-object p9, p2

    and-int/lit8 p2, p8, 0x4

    if-eqz p2, :cond_2

    iget-wide p3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->entityAddress:J

    :cond_2
    move-wide v0, p3

    and-int/lit8 p2, p8, 0x8

    if-eqz p2, :cond_3

    iget p5, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->crest:I

    :cond_3
    move v2, p5

    and-int/lit8 p2, p8, 0x10

    if-eqz p2, :cond_4

    iget p6, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->x:I

    :cond_4
    move v3, p6

    and-int/lit8 p2, p8, 0x20

    if-eqz p2, :cond_5

    iget p7, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->y:I

    :cond_5
    move v4, p7

    move-object p2, p0

    move p3, p1

    move-object p4, p9

    move-wide p5, v0

    move p7, v2

    move p8, v3

    move p9, v4

    invoke-virtual/range {p2 .. p9}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->copy(ILjava/lang/Integer;JIII)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->area:I

    return v0
.end method

.method public final component2()Ljava/lang/Integer;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->room:Ljava/lang/Integer;

    return-object v0
.end method

.method public final component3()J
    .locals 2

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->entityAddress:J

    return-wide v0
.end method

.method public final component4()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->crest:I

    return v0
.end method

.method public final component5()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->x:I

    return v0
.end method

.method public final component6()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->y:I

    return v0
.end method

.method public final copy(ILjava/lang/Integer;JIII)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;
    .locals 9

    new-instance v8, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;

    move-object v0, v8

    move v1, p1

    move-object v2, p2

    move-wide v3, p3

    move v5, p5

    move v6, p6

    move/from16 v7, p7

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;-><init>(ILjava/lang/Integer;JIII)V

    return-object v8
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->area:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->area:I

    if-eq v3, v4, :cond_2

    return v2

    :cond_2
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->room:Ljava/lang/Integer;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->room:Ljava/lang/Integer;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    return v2

    :cond_3
    iget-wide v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->entityAddress:J

    iget-wide v5, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->entityAddress:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_4

    return v2

    :cond_4
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->crest:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->crest:I

    if-eq v3, v4, :cond_5

    return v2

    :cond_5
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->x:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->x:I

    if-eq v3, v4, :cond_6

    return v2

    :cond_6
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->y:I

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->y:I

    if-eq v3, v1, :cond_7

    return v2

    :cond_7
    return v0
.end method

.method public final getArea()I
    .locals 1

    .line 94
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->area:I

    return v0
.end method

.method public final getCrest()I
    .locals 1

    .line 98
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->crest:I

    return v0
.end method

.method public final getEntityAddress()J
    .locals 2

    .line 97
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->entityAddress:J

    return-wide v0
.end method

.method public final getRoom()Ljava/lang/Integer;
    .locals 1

    .line 95
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->room:Ljava/lang/Integer;

    return-object v0
.end method

.method public final getX()I
    .locals 1

    .line 99
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->x:I

    return v0
.end method

.method public final getY()I
    .locals 1

    .line 100
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->y:I

    return v0
.end method

.method public hashCode()I
    .locals 4

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->area:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->room:Ljava/lang/Integer;

    if-nez v2, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->room:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_0
    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-wide v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->entityAddress:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->crest:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->x:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->y:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 9

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->area:I

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->room:Ljava/lang/Integer;

    iget-wide v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->entityAddress:J

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->crest:I

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->x:I

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$WindCrestLocation;->y:I

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "WindCrestLocation(area="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, ", room="

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", entityAddress="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", crest="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", x="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", y="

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
