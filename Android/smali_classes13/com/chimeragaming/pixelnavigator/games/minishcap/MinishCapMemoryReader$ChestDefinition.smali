.class final Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;
.super Ljava/lang/Object;
.source "MinishCapMemoryReader.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ChestDefinition"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0012\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\'\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\t\u0010\u0010\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0011\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0012\u001a\u00020\u0006H\u00c6\u0003J\t\u0010\u0013\u001a\u00020\u0003H\u00c6\u0003J1\u0010\u0014\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00062\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u0003H\u00c6\u0001J\u0013\u0010\u0015\u001a\u00020\u00062\u0008\u0010\u0016\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0017\u001a\u00020\u0003H\u00d6\u0001J\t\u0010\u0018\u001a\u00020\u0019H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\u000bR\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0011\u0010\u0007\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u000b\u00a8\u0006\u001a"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;",
        "",
        "x",
        "",
        "y",
        "big",
        "",
        "localFlag",
        "<init>",
        "(IIZI)V",
        "getX",
        "()I",
        "getY",
        "getBig",
        "()Z",
        "getLocalFlag",
        "component1",
        "component2",
        "component3",
        "component4",
        "copy",
        "equals",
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
.field private final big:Z

.field private final localFlag:I

.field private final x:I

.field private final y:I


# direct methods
.method public constructor <init>(IIZI)V
    .locals 0
    .param p1, "x"    # I
    .param p2, "y"    # I
    .param p3, "big"    # Z
    .param p4, "localFlag"    # I

    .line 82
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;->x:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;->y:I

    iput-boolean p3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;->big:Z

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;->localFlag:I

    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;IIZIILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;
    .locals 0

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_0

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;->x:I

    :cond_0
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_1

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;->y:I

    :cond_1
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_2

    iget-boolean p3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;->big:Z

    :cond_2
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_3

    iget p4, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;->localFlag:I

    :cond_3
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;->copy(IIZI)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;->x:I

    return v0
.end method

.method public final component2()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;->y:I

    return v0
.end method

.method public final component3()Z
    .locals 1

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;->big:Z

    return v0
.end method

.method public final component4()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;->localFlag:I

    return v0
.end method

.method public final copy(IIZI)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;
    .locals 1

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;-><init>(IIZI)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;->x:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;->x:I

    if-eq v3, v4, :cond_2

    return v2

    :cond_2
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;->y:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;->y:I

    if-eq v3, v4, :cond_3

    return v2

    :cond_3
    iget-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;->big:Z

    iget-boolean v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;->big:Z

    if-eq v3, v4, :cond_4

    return v2

    :cond_4
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;->localFlag:I

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;->localFlag:I

    if-eq v3, v1, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getBig()Z
    .locals 1

    .line 82
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;->big:Z

    return v0
.end method

.method public final getLocalFlag()I
    .locals 1

    .line 82
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;->localFlag:I

    return v0
.end method

.method public final getX()I
    .locals 1

    .line 82
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;->x:I

    return v0
.end method

.method public final getY()I
    .locals 1

    .line 82
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;->y:I

    return v0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;->x:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;->y:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;->big:Z

    invoke-static {v2}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;->localFlag:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;->x:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;->y:I

    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;->big:Z

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$ChestDefinition;->localFlag:I

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "ChestDefinition(x="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ", y="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", big="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", localFlag="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
