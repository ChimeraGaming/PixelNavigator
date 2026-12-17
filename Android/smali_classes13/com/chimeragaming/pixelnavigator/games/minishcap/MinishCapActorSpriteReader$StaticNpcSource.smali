.class final Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;
.super Ljava/lang/Object;
.source "MinishCapActorSpriteReader.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "StaticNpcSource"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0010\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B\'\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0006\u0010\u0008\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\t\u0010\nJ\t\u0010\u0012\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0013\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0014\u001a\u00020\u0007H\u00c6\u0003J\t\u0010\u0015\u001a\u00020\u0005H\u00c6\u0003J1\u0010\u0016\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00072\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u0005H\u00c6\u0001J\u0013\u0010\u0017\u001a\u00020\u00182\u0008\u0010\u0019\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001a\u001a\u00020\u0007H\u00d6\u0001J\t\u0010\u001b\u001a\u00020\u001cH\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u0011\u0010\u0008\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u000e\u00a8\u0006\u001d"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;",
        "",
        "frameKey",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;",
        "graphicsAddress",
        "",
        "graphicsSize",
        "",
        "paletteAddress",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;JIJ)V",
        "getFrameKey",
        "()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;",
        "getGraphicsAddress",
        "()J",
        "getGraphicsSize",
        "()I",
        "getPaletteAddress",
        "component1",
        "component2",
        "component3",
        "component4",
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
.field private final frameKey:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;

.field private final graphicsAddress:J

.field private final graphicsSize:I

.field private final paletteAddress:J


# direct methods
.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;JIJ)V
    .locals 1
    .param p1, "frameKey"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;
    .param p2, "graphicsAddress"    # J
    .param p4, "graphicsSize"    # I
    .param p5, "paletteAddress"    # J

    const-string v0, "frameKey"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 128
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 129
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;->frameKey:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;

    .line 130
    iput-wide p2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;->graphicsAddress:J

    .line 131
    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;->graphicsSize:I

    .line 132
    iput-wide p5, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;->paletteAddress:J

    .line 128
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;JIJILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;
    .locals 4

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;->frameKey:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;

    :cond_0
    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_1

    iget-wide p2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;->graphicsAddress:J

    :cond_1
    move-wide v0, p2

    and-int/lit8 p2, p7, 0x4

    if-eqz p2, :cond_2

    iget p4, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;->graphicsSize:I

    :cond_2
    move p8, p4

    and-int/lit8 p2, p7, 0x8

    if-eqz p2, :cond_3

    iget-wide p5, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;->paletteAddress:J

    :cond_3
    move-wide v2, p5

    move-object p2, p0

    move-object p3, p1

    move-wide p4, v0

    move p6, p8

    move-wide p7, v2

    invoke-virtual/range {p2 .. p8}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;->copy(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;JIJ)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;->frameKey:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;

    return-object v0
.end method

.method public final component2()J
    .locals 2

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;->graphicsAddress:J

    return-wide v0
.end method

.method public final component3()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;->graphicsSize:I

    return v0
.end method

.method public final component4()J
    .locals 2

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;->paletteAddress:J

    return-wide v0
.end method

.method public final copy(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;JIJ)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;
    .locals 8

    const-string v0, "frameKey"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;

    move-object v1, v0

    move-object v2, p1

    move-wide v3, p2

    move v5, p4

    move-wide v6, p5

    invoke-direct/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;-><init>(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;JIJ)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;->frameKey:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;->frameKey:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    return v2

    :cond_2
    iget-wide v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;->graphicsAddress:J

    iget-wide v5, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;->graphicsAddress:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_3

    return v2

    :cond_3
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;->graphicsSize:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;->graphicsSize:I

    if-eq v3, v4, :cond_4

    return v2

    :cond_4
    iget-wide v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;->paletteAddress:J

    iget-wide v5, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;->paletteAddress:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_5

    return v2

    :cond_5
    return v0
.end method

.method public final getFrameKey()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;
    .locals 1

    .line 129
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;->frameKey:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;

    return-object v0
.end method

.method public final getGraphicsAddress()J
    .locals 2

    .line 130
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;->graphicsAddress:J

    return-wide v0
.end method

.method public final getGraphicsSize()I
    .locals 1

    .line 131
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;->graphicsSize:I

    return v0
.end method

.method public final getPaletteAddress()J
    .locals 2

    .line 132
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;->paletteAddress:J

    return-wide v0
.end method

.method public hashCode()I
    .locals 4

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;->frameKey:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;->hashCode()I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-wide v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;->graphicsAddress:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;->graphicsSize:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-wide v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;->paletteAddress:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    add-int/2addr v1, v2

    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 8

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;->frameKey:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$FrameKey;

    iget-wide v1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;->graphicsAddress:J

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;->graphicsSize:I

    iget-wide v4, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActorSpriteReader$StaticNpcSource;->paletteAddress:J

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "StaticNpcSource(frameKey="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, ", graphicsAddress="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", graphicsSize="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", paletteAddress="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
