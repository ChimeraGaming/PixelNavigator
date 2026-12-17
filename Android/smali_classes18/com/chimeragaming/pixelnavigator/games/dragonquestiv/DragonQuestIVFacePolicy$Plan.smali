.class final Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Plan;
.super Ljava/lang/Object;
.source "DragonQuestIVFacePolicy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Plan"
.end annotation


# instance fields
.field final chunks:[Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Chunk;

.field final group:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Group;

.field final sizes:[B

.field visible:I


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Group;[B)V
    .locals 8

    .line 55
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Plan;->group:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Group;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Plan;->sizes:[B

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 57
    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    move v3, v2

    move v4, v3

    :goto_0
    array-length v5, p2

    if-ge v1, v5, :cond_1

    aget-byte v5, p2, v1

    and-int/lit8 v5, v5, 0x7f

    add-int v6, v2, v5

    const v7, 0xffff

    if-le v6, v7, :cond_0

    new-instance v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Chunk;

    invoke-direct {v6, v3, v2, v4, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Chunk;-><init>(IIII)V

    invoke-virtual {p1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/2addr v3, v2

    move v2, v0

    move v4, v1

    :cond_0
    add-int/2addr v2, v5

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 58
    :cond_1
    if-lez v2, :cond_2

    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Chunk;

    array-length p2, p2

    invoke-direct {v1, v3, v2, v4, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Chunk;-><init>(IIII)V

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2
    new-array p2, v0, [Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Chunk;

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Chunk;

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Plan;->chunks:[Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Chunk;

    .line 59
    return-void
.end method


# virtual methods
.method update([F)V
    .locals 11

    .line 61
    const/4 v0, 0x0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Plan;->visible:I

    .line 62
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Plan;->chunks:[Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Chunk;

    array-length v2, v1

    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_4

    aget-object v4, v1, v3

    iget v5, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Chunk;->first:I

    iget-object v6, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Chunk;->indices:Ljava/nio/ShortBuffer;

    invoke-virtual {v6}, Ljava/nio/ShortBuffer;->clear()Ljava/nio/Buffer;

    .line 63
    iget v6, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Chunk;->faceStart:I

    :goto_1
    iget v7, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Chunk;->faceEnd:I

    if-ge v6, v7, :cond_3

    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Plan;->sizes:[B

    aget-byte v7, v7, v6

    and-int/lit8 v7, v7, 0x7f

    .line 64
    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Plan;->sizes:[B

    aget-byte v8, v8, v6

    and-int/lit16 v8, v8, 0x80

    if-nez v8, :cond_2

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Plan;->group:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Group;

    iget v8, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Group;->billboard:I

    if-nez v8, :cond_0

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Plan;->group:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Group;

    iget-object v8, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Group;->vertices:Ljava/nio/FloatBuffer;

    invoke-static {v8, v5, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy;->front(Ljava/nio/FloatBuffer;I[F)Z

    move-result v8

    if-eqz v8, :cond_2

    :cond_0
    move v8, v0

    :goto_2
    if-ge v8, v7, :cond_1

    iget-object v9, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Chunk;->indices:Ljava/nio/ShortBuffer;

    iget v10, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Chunk;->first:I

    sub-int v10, v5, v10

    add-int/2addr v10, v8

    int-to-short v10, v10

    invoke-virtual {v9, v10}, Ljava/nio/ShortBuffer;->put(S)Ljava/nio/ShortBuffer;

    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    :cond_1
    iget v8, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Plan;->visible:I

    add-int/lit8 v8, v8, 0x1

    iput v8, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Plan;->visible:I

    :cond_2
    add-int/2addr v5, v7

    .line 63
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 65
    :cond_3
    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Chunk;->indices:Ljava/nio/ShortBuffer;

    invoke-virtual {v4}, Ljava/nio/ShortBuffer;->flip()Ljava/nio/Buffer;

    .line 62
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 67
    :cond_4
    return-void
.end method
