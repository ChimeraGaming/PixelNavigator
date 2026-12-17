.class final Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;
.super Ljava/lang/Object;
.source "MinishCapMemoryReader.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "AuthoredCollectibleDefinition"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0013\n\u0002\u0010\u000b\n\u0002\u0008\u0004\u0008\u0082\u0008\u0018\u00002\u00020\u0001B3\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007\u0012\u0008\u0008\u0002\u0010\u0008\u001a\u00020\t\u0012\u0008\u0008\u0002\u0010\n\u001a\u00020\t\u00a2\u0006\u0004\u0008\u000b\u0010\u000cJ\t\u0010\u0016\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0017\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0018\u001a\u00020\u0007H\u00c6\u0003J\t\u0010\u0019\u001a\u00020\tH\u00c6\u0003J\t\u0010\u001a\u001a\u00020\tH\u00c6\u0003J;\u0010\u001b\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00072\u0008\u0008\u0002\u0010\u0008\u001a\u00020\t2\u0008\u0008\u0002\u0010\n\u001a\u00020\tH\u00c6\u0001J\u0013\u0010\u001c\u001a\u00020\u001d2\u0008\u0010\u001e\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001f\u001a\u00020\tH\u00d6\u0001J\t\u0010 \u001a\u00020\u0007H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012R\u0011\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0014R\u0011\u0010\n\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0015\u0010\u0014\u00a8\u0006!"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;",
        "",
        "sourceAddress",
        "",
        "entity",
        "Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;",
        "label",
        "",
        "collectedFlag",
        "",
        "revealFlag",
        "<init>",
        "(JLcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;Ljava/lang/String;II)V",
        "getSourceAddress",
        "()J",
        "getEntity",
        "()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;",
        "getLabel",
        "()Ljava/lang/String;",
        "getCollectedFlag",
        "()I",
        "getRevealFlag",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "copy",
        "equals",
        "",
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
.field private final collectedFlag:I

.field private final entity:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;

.field private final label:Ljava/lang/String;

.field private final revealFlag:I

.field private final sourceAddress:J


# direct methods
.method public constructor <init>(JLcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;Ljava/lang/String;II)V
    .locals 1
    .param p1, "sourceAddress"    # J
    .param p3, "entity"    # Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;
    .param p4, "label"    # Ljava/lang/String;
    .param p5, "collectedFlag"    # I
    .param p6, "revealFlag"    # I

    const-string v0, "entity"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "label"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 84
    iput-wide p1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;->sourceAddress:J

    .line 85
    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;->entity:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;

    .line 86
    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;->label:Ljava/lang/String;

    .line 88
    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;->collectedFlag:I

    .line 90
    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;->revealFlag:I

    .line 83
    return-void
.end method

.method public synthetic constructor <init>(JLcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;Ljava/lang/String;IIILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 9

    .line 83
    and-int/lit8 v0, p7, 0x8

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 88
    move v7, v1

    goto :goto_0

    .line 83
    :cond_0
    move v7, p5

    :goto_0
    and-int/lit8 v0, p7, 0x10

    if-eqz v0, :cond_1

    .line 90
    move v8, v1

    goto :goto_1

    .line 83
    :cond_1
    move v8, p6

    :goto_1
    move-object v2, p0

    move-wide v3, p1

    move-object v5, p3

    move-object v6, p4

    invoke-direct/range {v2 .. v8}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;-><init>(JLcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;Ljava/lang/String;II)V

    .line 91
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;JLcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;Ljava/lang/String;IIILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;
    .locals 7

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_0

    iget-wide p1, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;->sourceAddress:J

    :cond_0
    move-wide v1, p1

    and-int/lit8 p1, p7, 0x2

    if-eqz p1, :cond_1

    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;->entity:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;

    :cond_1
    move-object v3, p3

    and-int/lit8 p1, p7, 0x4

    if-eqz p1, :cond_2

    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;->label:Ljava/lang/String;

    :cond_2
    move-object v4, p4

    and-int/lit8 p1, p7, 0x8

    if-eqz p1, :cond_3

    iget p5, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;->collectedFlag:I

    :cond_3
    move v5, p5

    and-int/lit8 p1, p7, 0x10

    if-eqz p1, :cond_4

    iget p6, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;->revealFlag:I

    :cond_4
    move v6, p6

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;->copy(JLcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;Ljava/lang/String;II)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()J
    .locals 2

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;->sourceAddress:J

    return-wide v0
.end method

.method public final component2()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;->entity:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;

    return-object v0
.end method

.method public final component3()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;->label:Ljava/lang/String;

    return-object v0
.end method

.method public final component4()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;->collectedFlag:I

    return v0
.end method

.method public final component5()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;->revealFlag:I

    return v0
.end method

.method public final copy(JLcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;Ljava/lang/String;II)Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;
    .locals 8

    const-string v0, "entity"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "label"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;

    move-object v1, v0

    move-wide v2, p1

    move-object v4, p3

    move-object v5, p4

    move v6, p5

    move v7, p6

    invoke-direct/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;-><init>(JLcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;Ljava/lang/String;II)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;

    iget-wide v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;->sourceAddress:J

    iget-wide v5, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;->sourceAddress:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_2

    return v2

    :cond_2
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;->entity:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;->entity:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    return v2

    :cond_3
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;->label:Ljava/lang/String;

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;->label:Ljava/lang/String;

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    return v2

    :cond_4
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;->collectedFlag:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;->collectedFlag:I

    if-eq v3, v4, :cond_5

    return v2

    :cond_5
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;->revealFlag:I

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;->revealFlag:I

    if-eq v3, v1, :cond_6

    return v2

    :cond_6
    return v0
.end method

.method public final getCollectedFlag()I
    .locals 1

    .line 88
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;->collectedFlag:I

    return v0
.end method

.method public final getEntity()Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;
    .locals 1

    .line 85
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;->entity:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;

    return-object v0
.end method

.method public final getLabel()Ljava/lang/String;
    .locals 1

    .line 86
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;->label:Ljava/lang/String;

    return-object v0
.end method

.method public final getRevealFlag()I
    .locals 1

    .line 90
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;->revealFlag:I

    return v0
.end method

.method public final getSourceAddress()J
    .locals 2

    .line 84
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;->sourceAddress:J

    return-wide v0
.end method

.method public hashCode()I
    .locals 3

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;->sourceAddress:J

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;->entity:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;->hashCode()I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;->label:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;->collectedFlag:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;->revealFlag:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v0, v2

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 8

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;->sourceAddress:J

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;->entity:Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapAuthoredEntity;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;->label:Ljava/lang/String;

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;->collectedFlag:I

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/games/minishcap/MinishCapMemoryReader$AuthoredCollectibleDefinition;->revealFlag:I

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "AuthoredCollectibleDefinition(sourceAddress="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", entity="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", label="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", collectedFlag="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", revealFlag="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
