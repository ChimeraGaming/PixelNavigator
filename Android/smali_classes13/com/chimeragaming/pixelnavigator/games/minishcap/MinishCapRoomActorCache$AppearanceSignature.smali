.class final Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$AppearanceSignature;
.super Ljava/lang/Object;
.source "MinishCapRoomActorCache.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "AppearanceSignature"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0016\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B1\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0003\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\t\u0010\u0012\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0013\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0014\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0015\u001a\u00020\u0003H\u00c6\u0003J\u0010\u0010\u0016\u001a\u0004\u0018\u00010\u0003H\u00c6\u0003\u00a2\u0006\u0002\u0010\u0010JB\u0010\u0017\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00032\n\u0008\u0002\u0010\u0007\u001a\u0004\u0018\u00010\u0003H\u00c6\u0001\u00a2\u0006\u0002\u0010\u0018J\u0013\u0010\u0019\u001a\u00020\u001a2\u0008\u0010\u001b\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001c\u001a\u00020\u0003H\u00d6\u0001J\t\u0010\u001d\u001a\u00020\u001eH\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\u000bR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000bR\u0011\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000bR\u0015\u0010\u0007\u001a\u0004\u0018\u00010\u0003\u00a2\u0006\n\n\u0002\u0010\u0011\u001a\u0004\u0008\u000f\u0010\u0010\u00a8\u0006\u001f"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$AppearanceSignature;",
        "",
        "kind",
        "",
        "id",
        "type",
        "type2",
        "delayedTimer",
        "<init>",
        "(IIIILjava/lang/Integer;)V",
        "getKind",
        "()I",
        "getId",
        "getType",
        "getType2",
        "getDelayedTimer",
        "()Ljava/lang/Integer;",
        "Ljava/lang/Integer;",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "copy",
        "(IIIILjava/lang/Integer;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$AppearanceSignature;",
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
.field private final delayedTimer:Ljava/lang/Integer;

.field private final id:I

.field private final kind:I

.field private final type:I

.field private final type2:I


# direct methods
.method public constructor <init>(IIIILjava/lang/Integer;)V
    .locals 0
    .param p1, "kind"    # I
    .param p2, "id"    # I
    .param p3, "type"    # I
    .param p4, "type2"    # I
    .param p5, "delayedTimer"    # Ljava/lang/Integer;

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$AppearanceSignature;->kind:I

    .line 34
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$AppearanceSignature;->id:I

    .line 35
    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$AppearanceSignature;->type:I

    .line 36
    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$AppearanceSignature;->type2:I

    .line 37
    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$AppearanceSignature;->delayedTimer:Ljava/lang/Integer;

    .line 32
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$AppearanceSignature;IIIILjava/lang/Integer;ILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$AppearanceSignature;
    .locals 3

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$AppearanceSignature;->kind:I

    :cond_0
    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_1

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$AppearanceSignature;->id:I

    :cond_1
    move p7, p2

    and-int/lit8 p2, p6, 0x4

    if-eqz p2, :cond_2

    iget p3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$AppearanceSignature;->type:I

    :cond_2
    move v0, p3

    and-int/lit8 p2, p6, 0x8

    if-eqz p2, :cond_3

    iget p4, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$AppearanceSignature;->type2:I

    :cond_3
    move v1, p4

    and-int/lit8 p2, p6, 0x10

    if-eqz p2, :cond_4

    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$AppearanceSignature;->delayedTimer:Ljava/lang/Integer;

    :cond_4
    move-object v2, p5

    move-object p2, p0

    move p3, p1

    move p4, p7

    move p5, v0

    move p6, v1

    move-object p7, v2

    invoke-virtual/range {p2 .. p7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$AppearanceSignature;->copy(IIIILjava/lang/Integer;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$AppearanceSignature;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$AppearanceSignature;->kind:I

    return v0
.end method

.method public final component2()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$AppearanceSignature;->id:I

    return v0
.end method

.method public final component3()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$AppearanceSignature;->type:I

    return v0
.end method

.method public final component4()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$AppearanceSignature;->type2:I

    return v0
.end method

.method public final component5()Ljava/lang/Integer;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$AppearanceSignature;->delayedTimer:Ljava/lang/Integer;

    return-object v0
.end method

.method public final copy(IIIILjava/lang/Integer;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$AppearanceSignature;
    .locals 7

    new-instance v6, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$AppearanceSignature;

    move-object v0, v6

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$AppearanceSignature;-><init>(IIIILjava/lang/Integer;)V

    return-object v6
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$AppearanceSignature;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$AppearanceSignature;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$AppearanceSignature;->kind:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$AppearanceSignature;->kind:I

    if-eq v3, v4, :cond_2

    return v2

    :cond_2
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$AppearanceSignature;->id:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$AppearanceSignature;->id:I

    if-eq v3, v4, :cond_3

    return v2

    :cond_3
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$AppearanceSignature;->type:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$AppearanceSignature;->type:I

    if-eq v3, v4, :cond_4

    return v2

    :cond_4
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$AppearanceSignature;->type2:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$AppearanceSignature;->type2:I

    if-eq v3, v4, :cond_5

    return v2

    :cond_5
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$AppearanceSignature;->delayedTimer:Ljava/lang/Integer;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$AppearanceSignature;->delayedTimer:Ljava/lang/Integer;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    return v2

    :cond_6
    return v0
.end method

.method public final getDelayedTimer()Ljava/lang/Integer;
    .locals 1

    .line 37
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$AppearanceSignature;->delayedTimer:Ljava/lang/Integer;

    return-object v0
.end method

.method public final getId()I
    .locals 1

    .line 34
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$AppearanceSignature;->id:I

    return v0
.end method

.method public final getKind()I
    .locals 1

    .line 33
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$AppearanceSignature;->kind:I

    return v0
.end method

.method public final getType()I
    .locals 1

    .line 35
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$AppearanceSignature;->type:I

    return v0
.end method

.method public final getType2()I
    .locals 1

    .line 36
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$AppearanceSignature;->type2:I

    return v0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$AppearanceSignature;->kind:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$AppearanceSignature;->id:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$AppearanceSignature;->type:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$AppearanceSignature;->type2:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$AppearanceSignature;->delayedTimer:Ljava/lang/Integer;

    if-nez v2, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$AppearanceSignature;->delayedTimer:Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_0
    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 7

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$AppearanceSignature;->kind:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$AppearanceSignature;->id:I

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$AppearanceSignature;->type:I

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$AppearanceSignature;->type2:I

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapRoomActorCache$AppearanceSignature;->delayedTimer:Ljava/lang/Integer;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "AppearanceSignature(kind="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ", id="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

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

    const-string v1, ", delayedTimer="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
