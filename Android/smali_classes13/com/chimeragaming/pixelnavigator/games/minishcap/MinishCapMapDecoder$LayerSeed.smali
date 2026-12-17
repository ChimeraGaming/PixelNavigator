.class final Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;
.super Ljava/lang/Object;
.source "MinishCapMapDecoder.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "LayerSeed"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0012\n\u0000\n\u0002\u0010\"\n\u0002\u0010\u0008\n\u0002\u0008\u0015\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B5\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0003\u0012\u0006\u0010\u0007\u001a\u00020\u0008\u0012\u000c\u0010\t\u001a\u0008\u0012\u0004\u0012\u00020\u000b0\n\u00a2\u0006\u0004\u0008\u000c\u0010\rJ\t\u0010\u0017\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0018\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0019\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001a\u001a\u00020\u0008H\u00c6\u0003J\u000f\u0010\u001b\u001a\u0008\u0012\u0004\u0012\u00020\u000b0\nH\u00c6\u0003JA\u0010\u001c\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00082\u000e\u0008\u0002\u0010\t\u001a\u0008\u0012\u0004\u0012\u00020\u000b0\nH\u00c6\u0001J\u0013\u0010\u001d\u001a\u00020\u00052\u0008\u0010\u001e\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001f\u001a\u00020\u000bH\u00d6\u0001J\t\u0010 \u001a\u00020!H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011R\u0011\u0010\u0006\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u000fR\u0011\u0010\u0007\u001a\u00020\u0008\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0014R\u0017\u0010\t\u001a\u0008\u0012\u0004\u0012\u00020\u000b0\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0015\u0010\u0016\u00a8\u0006\""
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;",
        "",
        "base",
        "",
        "top",
        "",
        "settingsPointer",
        "map",
        "",
        "used",
        "",
        "",
        "<init>",
        "(JZJ[BLjava/util/Set;)V",
        "getBase",
        "()J",
        "getTop",
        "()Z",
        "getSettingsPointer",
        "getMap",
        "()[B",
        "getUsed",
        "()Ljava/util/Set;",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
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
.field private final base:J

.field private final map:[B

.field private final settingsPointer:J

.field private final top:Z

.field private final used:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(JZJ[BLjava/util/Set;)V
    .locals 1
    .param p1, "base"    # J
    .param p3, "top"    # Z
    .param p4, "settingsPointer"    # J
    .param p6, "map"    # [B
    .param p7, "used"    # Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JZJ[B",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    const-string v0, "map"

    invoke-static {p6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "used"

    invoke-static {p7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 695
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 696
    iput-wide p1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;->base:J

    .line 697
    iput-boolean p3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;->top:Z

    .line 698
    iput-wide p4, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;->settingsPointer:J

    .line 699
    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;->map:[B

    .line 700
    iput-object p7, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;->used:Ljava/util/Set;

    .line 695
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;JZJ[BLjava/util/Set;ILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;
    .locals 8

    move-object v0, p0

    and-int/lit8 v1, p8, 0x1

    if-eqz v1, :cond_0

    iget-wide v1, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;->base:J

    goto :goto_0

    :cond_0
    move-wide v1, p1

    :goto_0
    and-int/lit8 v3, p8, 0x2

    if-eqz v3, :cond_1

    iget-boolean v3, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;->top:Z

    goto :goto_1

    :cond_1
    move v3, p3

    :goto_1
    and-int/lit8 v4, p8, 0x4

    if-eqz v4, :cond_2

    iget-wide v4, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;->settingsPointer:J

    goto :goto_2

    :cond_2
    move-wide v4, p4

    :goto_2
    and-int/lit8 v6, p8, 0x8

    if-eqz v6, :cond_3

    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;->map:[B

    goto :goto_3

    :cond_3
    move-object v6, p6

    :goto_3
    and-int/lit8 v7, p8, 0x10

    if-eqz v7, :cond_4

    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;->used:Ljava/util/Set;

    goto :goto_4

    :cond_4
    move-object v7, p7

    :goto_4
    move-wide p1, v1

    move p3, v3

    move-wide p4, v4

    move-object p6, v6

    move-object p7, v7

    invoke-virtual/range {p0 .. p7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;->copy(JZJ[BLjava/util/Set;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()J
    .locals 2

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;->base:J

    return-wide v0
.end method

.method public final component2()Z
    .locals 1

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;->top:Z

    return v0
.end method

.method public final component3()J
    .locals 2

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;->settingsPointer:J

    return-wide v0
.end method

.method public final component4()[B
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;->map:[B

    return-object v0
.end method

.method public final component5()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;->used:Ljava/util/Set;

    return-object v0
.end method

.method public final copy(JZJ[BLjava/util/Set;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JZJ[B",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;)",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;"
        }
    .end annotation

    const-string v0, "map"

    move-object/from16 v9, p6

    invoke-static {v9, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "used"

    move-object/from16 v10, p7

    invoke-static {v10, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;

    move-object v1, v0

    move-wide v2, p1

    move v4, p3

    move-wide v5, p4

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    invoke-direct/range {v1 .. v8}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;-><init>(JZJ[BLjava/util/Set;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;

    iget-wide v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;->base:J

    iget-wide v5, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;->base:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_2

    return v2

    :cond_2
    iget-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;->top:Z

    iget-boolean v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;->top:Z

    if-eq v3, v4, :cond_3

    return v2

    :cond_3
    iget-wide v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;->settingsPointer:J

    iget-wide v5, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;->settingsPointer:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_4

    return v2

    :cond_4
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;->map:[B

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;->map:[B

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    return v2

    :cond_5
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;->used:Ljava/util/Set;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;->used:Ljava/util/Set;

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    return v2

    :cond_6
    return v0
.end method

.method public final getBase()J
    .locals 2

    .line 696
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;->base:J

    return-wide v0
.end method

.method public final getMap()[B
    .locals 1

    .line 699
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;->map:[B

    return-object v0
.end method

.method public final getSettingsPointer()J
    .locals 2

    .line 698
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;->settingsPointer:J

    return-wide v0
.end method

.method public final getTop()Z
    .locals 1

    .line 697
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;->top:Z

    return v0
.end method

.method public final getUsed()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 700
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;->used:Ljava/util/Set;

    return-object v0
.end method

.method public hashCode()I
    .locals 4

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;->base:J

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;->top:Z

    invoke-static {v2}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-wide v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;->settingsPointer:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;->map:[B

    invoke-static {v2}, Ljava/util/Arrays;->hashCode([B)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;->used:Ljava/util/Set;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 9

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;->base:J

    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;->top:Z

    iget-wide v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;->settingsPointer:J

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;->map:[B

    invoke-static {v5}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMapDecoder$LayerSeed;->used:Ljava/util/Set;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "LayerSeed(base="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", top="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", settingsPointer="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", map="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", used="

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
