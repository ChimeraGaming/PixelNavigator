.class final Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedActors;
.super Ljava/lang/Object;
.source "MinishCapMemoryReader.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "DelayedActors"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00006\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010$\n\u0002\u0010\t\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u000f\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B1\u0012\u0012\u0010\u0002\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00050\u0003\u0012\u000c\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0007\u0012\u0006\u0010\t\u001a\u00020\n\u00a2\u0006\u0004\u0008\u000b\u0010\u000cJ\u0015\u0010\u0013\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00050\u0003H\u00c6\u0003J\u000f\u0010\u0014\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0007H\u00c6\u0003J\t\u0010\u0015\u001a\u00020\nH\u00c6\u0003J9\u0010\u0016\u001a\u00020\u00002\u0014\u0008\u0002\u0010\u0002\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00050\u00032\u000e\u0008\u0002\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u00072\u0008\u0008\u0002\u0010\t\u001a\u00020\nH\u00c6\u0001J\u0013\u0010\u0017\u001a\u00020\n2\u0008\u0010\u0018\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0019\u001a\u00020\u001aH\u00d6\u0001J\t\u0010\u001b\u001a\u00020\u001cH\u00d6\u0001R\u001d\u0010\u0002\u001a\u000e\u0012\u0004\u0012\u00020\u0004\u0012\u0004\u0012\u00020\u00050\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0017\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u0011\u0010\t\u001a\u00020\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012\u00a8\u0006\u001d"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedActors;",
        "",
        "activeMetadata",
        "",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;",
        "dormant",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;",
        "complete",
        "",
        "<init>",
        "(Ljava/util/Map;Ljava/util/List;Z)V",
        "getActiveMetadata",
        "()Ljava/util/Map;",
        "getDormant",
        "()Ljava/util/List;",
        "getComplete",
        "()Z",
        "component1",
        "component2",
        "component3",
        "copy",
        "equals",
        "other",
        "hashCode",
        "",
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
.field private final activeMetadata:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;",
            ">;"
        }
    .end annotation
.end field

.field private final complete:Z

.field private final dormant:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/Map;Ljava/util/List;Z)V
    .locals 1
    .param p1, "activeMetadata"    # Ljava/util/Map;
    .param p2, "dormant"    # Ljava/util/List;
    .param p3, "complete"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;",
            ">;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;",
            ">;Z)V"
        }
    .end annotation

    const-string v0, "activeMetadata"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dormant"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 113
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 114
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedActors;->activeMetadata:Ljava/util/Map;

    .line 115
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedActors;->dormant:Ljava/util/List;

    .line 116
    iput-boolean p3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedActors;->complete:Z

    .line 113
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedActors;Ljava/util/Map;Ljava/util/List;ZILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedActors;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedActors;->activeMetadata:Ljava/util/Map;

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedActors;->dormant:Ljava/util/List;

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    iget-boolean p3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedActors;->complete:Z

    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedActors;->copy(Ljava/util/Map;Ljava/util/List;Z)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedActors;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedActors;->activeMetadata:Ljava/util/Map;

    return-object v0
.end method

.method public final component2()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedActors;->dormant:Ljava/util/List;

    return-object v0
.end method

.method public final component3()Z
    .locals 1

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedActors;->complete:Z

    return v0
.end method

.method public final copy(Ljava/util/Map;Ljava/util/List;Z)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedActors;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;",
            ">;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;",
            ">;Z)",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedActors;"
        }
    .end annotation

    const-string v0, "activeMetadata"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "dormant"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedActors;

    invoke-direct {v0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedActors;-><init>(Ljava/util/Map;Ljava/util/List;Z)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedActors;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedActors;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedActors;->activeMetadata:Ljava/util/Map;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedActors;->activeMetadata:Ljava/util/Map;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    return v2

    :cond_2
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedActors;->dormant:Ljava/util/List;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedActors;->dormant:Ljava/util/List;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    return v2

    :cond_3
    iget-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedActors;->complete:Z

    iget-boolean v1, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedActors;->complete:Z

    if-eq v3, v1, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getActiveMetadata()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedNpcRecord;",
            ">;"
        }
    .end annotation

    .line 114
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedActors;->activeMetadata:Ljava/util/Map;

    return-object v0
.end method

.method public final getComplete()Z
    .locals 1

    .line 116
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedActors;->complete:Z

    return v0
.end method

.method public final getDormant()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapActor;",
            ">;"
        }
    .end annotation

    .line 115
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedActors;->dormant:Ljava/util/List;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedActors;->activeMetadata:Ljava/util/Map;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedActors;->dormant:Ljava/util/List;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedActors;->complete:Z

    invoke-static {v2}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v2

    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedActors;->activeMetadata:Ljava/util/Map;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedActors;->dormant:Ljava/util/List;

    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$DelayedActors;->complete:Z

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "DelayedActors(activeMetadata="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", dormant="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", complete="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
