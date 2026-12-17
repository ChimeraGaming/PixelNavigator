.class public final Lcom/chimeragaming/pixelnavigator/library/GameSaveStore$RenameResult;
.super Ljava/lang/Object;
.source "GameSaveStore.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/library/GameSaveStore;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "RenameResult"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u000e\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0086\u0008\u0018\u00002\u00020\u0001B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J\t\u0010\u000e\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u000f\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0010\u001a\u00020\u0006H\u00c6\u0003J\'\u0010\u0011\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u0006H\u00c6\u0001J\u0013\u0010\u0012\u001a\u00020\u00062\u0008\u0010\u0013\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0014\u001a\u00020\u0015H\u00d6\u0001J\t\u0010\u0016\u001a\u00020\u0003H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\nR\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\r\u00a8\u0006\u0017"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/library/GameSaveStore$RenameResult;",
        "",
        "oldName",
        "",
        "newName",
        "alreadyMatched",
        "",
        "<init>",
        "(Ljava/lang/String;Ljava/lang/String;Z)V",
        "getOldName",
        "()Ljava/lang/String;",
        "getNewName",
        "getAlreadyMatched",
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
.field private final alreadyMatched:Z

.field private final newName:Ljava/lang/String;

.field private final oldName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 1
    .param p1, "oldName"    # Ljava/lang/String;
    .param p2, "newName"    # Ljava/lang/String;
    .param p3, "alreadyMatched"    # Z

    const-string v0, "oldName"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "newName"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/library/GameSaveStore$RenameResult;->oldName:Ljava/lang/String;

    .line 14
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/library/GameSaveStore$RenameResult;->newName:Ljava/lang/String;

    .line 15
    iput-boolean p3, p0, Lcom/chimeragaming/pixelnavigator/library/GameSaveStore$RenameResult;->alreadyMatched:Z

    .line 12
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/library/GameSaveStore$RenameResult;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/library/GameSaveStore$RenameResult;
    .locals 0

    and-int/lit8 p5, p4, 0x1

    if-eqz p5, :cond_0

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/library/GameSaveStore$RenameResult;->oldName:Ljava/lang/String;

    :cond_0
    and-int/lit8 p5, p4, 0x2

    if-eqz p5, :cond_1

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/library/GameSaveStore$RenameResult;->newName:Ljava/lang/String;

    :cond_1
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_2

    iget-boolean p3, p0, Lcom/chimeragaming/pixelnavigator/library/GameSaveStore$RenameResult;->alreadyMatched:Z

    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/library/GameSaveStore$RenameResult;->copy(Ljava/lang/String;Ljava/lang/String;Z)Lcom/chimeragaming/pixelnavigator/library/GameSaveStore$RenameResult;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/library/GameSaveStore$RenameResult;->oldName:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/library/GameSaveStore$RenameResult;->newName:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Z
    .locals 1

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/library/GameSaveStore$RenameResult;->alreadyMatched:Z

    return v0
.end method

.method public final copy(Ljava/lang/String;Ljava/lang/String;Z)Lcom/chimeragaming/pixelnavigator/library/GameSaveStore$RenameResult;
    .locals 1

    const-string v0, "oldName"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "newName"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/library/GameSaveStore$RenameResult;

    invoke-direct {v0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/library/GameSaveStore$RenameResult;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/library/GameSaveStore$RenameResult;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/library/GameSaveStore$RenameResult;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/library/GameSaveStore$RenameResult;->oldName:Ljava/lang/String;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/library/GameSaveStore$RenameResult;->oldName:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    return v2

    :cond_2
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/library/GameSaveStore$RenameResult;->newName:Ljava/lang/String;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/library/GameSaveStore$RenameResult;->newName:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    return v2

    :cond_3
    iget-boolean v3, p0, Lcom/chimeragaming/pixelnavigator/library/GameSaveStore$RenameResult;->alreadyMatched:Z

    iget-boolean v1, v1, Lcom/chimeragaming/pixelnavigator/library/GameSaveStore$RenameResult;->alreadyMatched:Z

    if-eq v3, v1, :cond_4

    return v2

    :cond_4
    return v0
.end method

.method public final getAlreadyMatched()Z
    .locals 1

    .line 15
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/library/GameSaveStore$RenameResult;->alreadyMatched:Z

    return v0
.end method

.method public final getNewName()Ljava/lang/String;
    .locals 1

    .line 14
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/library/GameSaveStore$RenameResult;->newName:Ljava/lang/String;

    return-object v0
.end method

.method public final getOldName()Ljava/lang/String;
    .locals 1

    .line 13
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/library/GameSaveStore$RenameResult;->oldName:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/library/GameSaveStore$RenameResult;->oldName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/library/GameSaveStore$RenameResult;->newName:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/library/GameSaveStore$RenameResult;->alreadyMatched:Z

    invoke-static {v2}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v2

    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/library/GameSaveStore$RenameResult;->oldName:Ljava/lang/String;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/library/GameSaveStore$RenameResult;->newName:Ljava/lang/String;

    iget-boolean v2, p0, Lcom/chimeragaming/pixelnavigator/library/GameSaveStore$RenameResult;->alreadyMatched:Z

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "RenameResult(oldName="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ", newName="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", alreadyMatched="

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
