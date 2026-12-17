.class final Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$CompositeKey;
.super Ljava/lang/Object;
.source "MinishCapActorSpriteReader.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CompositeKey"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u000c\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B%\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u000c\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u0006\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\t\u0010\u000f\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0010\u001a\u00020\u0003H\u00c6\u0003J\u000f\u0010\u0011\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u0006H\u00c6\u0003J-\u0010\u0012\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u000e\u0008\u0002\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u0006H\u00c6\u0001J\u0013\u0010\u0013\u001a\u00020\u00142\u0008\u0010\u0015\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0016\u001a\u00020\u0003H\u00d6\u0001J\t\u0010\u0017\u001a\u00020\u0018H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\u000bR\u0017\u0010\u0005\u001a\u0008\u0012\u0004\u0012\u00020\u00070\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000e\u00a8\u0006\u0019"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$CompositeKey;",
        "",
        "width",
        "",
        "height",
        "placements",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$PlacementKey;",
        "<init>",
        "(IILjava/util/List;)V",
        "getWidth",
        "()I",
        "getHeight",
        "getPlacements",
        "()Ljava/util/List;",
        "component1",
        "component2",
        "component3",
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
.field private final height:I

.field private final placements:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$PlacementKey;",
            ">;"
        }
    .end annotation
.end field

.field private final width:I


# direct methods
.method public constructor <init>(IILjava/util/List;)V
    .locals 1
    .param p1, "width"    # I
    .param p2, "height"    # I
    .param p3, "placements"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$PlacementKey;",
            ">;)V"
        }
    .end annotation

    const-string v0, "placements"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 92
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$CompositeKey;->width:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$CompositeKey;->height:I

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$CompositeKey;->placements:Ljava/util/List;

    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$CompositeKey;IILjava/util/List;ILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$CompositeKey;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$CompositeKey;->width:I

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$CompositeKey;->height:I

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$CompositeKey;->placements:Ljava/util/List;

    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$CompositeKey;->copy(IILjava/util/List;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$CompositeKey;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$CompositeKey;->width:I

    return v0
.end method

.method public final component2()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$CompositeKey;->height:I

    return v0
.end method

.method public final component3()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$PlacementKey;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$CompositeKey;->placements:Ljava/util/List;

    return-object v0
.end method

.method public final copy(IILjava/util/List;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$CompositeKey;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$PlacementKey;",
            ">;)",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$CompositeKey;"
        }
    .end annotation

    const-string v0, "placements"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$CompositeKey;

    invoke-direct {v0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$CompositeKey;-><init>(IILjava/util/List;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$CompositeKey;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$CompositeKey;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$CompositeKey;->width:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$CompositeKey;->width:I

    if-eq v3, v4, :cond_2

    return v2

    :cond_2
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$CompositeKey;->height:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$CompositeKey;->height:I

    if-eq v3, v4, :cond_3

    return v2

    :cond_3
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$CompositeKey;->placements:Ljava/util/List;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$CompositeKey;->placements:Ljava/util/List;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getHeight()I
    .locals 1

    .line 92
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$CompositeKey;->height:I

    return v0
.end method

.method public final getPlacements()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$PlacementKey;",
            ">;"
        }
    .end annotation

    .line 92
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$CompositeKey;->placements:Ljava/util/List;

    return-object v0
.end method

.method public final getWidth()I
    .locals 1

    .line 92
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$CompositeKey;->width:I

    return v0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$CompositeKey;->width:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$CompositeKey;->height:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$CompositeKey;->placements:Ljava/util/List;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$CompositeKey;->width:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$CompositeKey;->height:I

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$CompositeKey;->placements:Ljava/util/List;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "CompositeKey(width="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", height="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", placements="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
