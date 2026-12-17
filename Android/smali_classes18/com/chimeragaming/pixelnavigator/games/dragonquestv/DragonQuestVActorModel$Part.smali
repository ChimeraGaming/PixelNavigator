.class public final Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel$Part;
.super Ljava/lang/Object;
.source "DragonQuestVActorModel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Part"
.end annotation


# instance fields
.field public final colors:[F

.field public final count:I

.field public final indices:Ljava/nio/ShortBuffer;

.field public final joints:[I

.field public final positions:[F

.field public final texture:Ljava/lang/String;

.field public final uv:[F

.field public final weights:[F


# direct methods
.method constructor <init>(Ljava/lang/String;I[F[F[F[F[ILjava/nio/ShortBuffer;)V
    .locals 0

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel$Part;->texture:Ljava/lang/String;

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel$Part;->count:I

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel$Part;->positions:[F

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel$Part;->uv:[F

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel$Part;->colors:[F

    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel$Part;->weights:[F

    iput-object p7, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel$Part;->joints:[I

    iput-object p8, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel$Part;->indices:Ljava/nio/ShortBuffer;

    return-void
.end method


# virtual methods
.method public skin([FLjava/nio/FloatBuffer;)V
    .locals 13

    .line 14
    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    move v1, v0

    :goto_0
    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel$Part;->count:I

    if-ge v1, v2, :cond_3

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel$Part;->positions:[F

    mul-int/lit8 v3, v1, 0x3

    aget v2, v2, v3

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel$Part;->positions:[F

    add-int/lit8 v5, v3, 0x1

    aget v4, v4, v5

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel$Part;->positions:[F

    add-int/lit8 v3, v3, 0x2

    aget v3, v5, v3

    .line 15
    const/4 v5, 0x0

    move v8, v0

    move v6, v5

    move v7, v6

    :goto_1
    const/4 v9, 0x4

    if-ge v8, v9, :cond_1

    iget-object v9, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel$Part;->joints:[I

    mul-int/lit8 v10, v1, 0x4

    add-int/2addr v10, v8

    aget v9, v9, v10

    if-gez v9, :cond_0

    goto :goto_2

    :cond_0
    mul-int/lit8 v9, v9, 0x10

    iget-object v11, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel$Part;->weights:[F

    aget v10, v11, v10

    aget v11, p1, v9

    mul-float/2addr v11, v2

    add-int/lit8 v12, v9, 0x4

    aget v12, p1, v12

    mul-float/2addr v12, v4

    add-float/2addr v11, v12

    add-int/lit8 v12, v9, 0x8

    aget v12, p1, v12

    mul-float/2addr v12, v3

    add-float/2addr v11, v12

    add-int/lit8 v12, v9, 0xc

    aget v12, p1, v12

    add-float/2addr v11, v12

    mul-float/2addr v11, v10

    add-float/2addr v5, v11

    add-int/lit8 v11, v9, 0x1

    aget v11, p1, v11

    mul-float/2addr v11, v2

    add-int/lit8 v12, v9, 0x5

    aget v12, p1, v12

    mul-float/2addr v12, v4

    add-float/2addr v11, v12

    add-int/lit8 v12, v9, 0x9

    aget v12, p1, v12

    mul-float/2addr v12, v3

    add-float/2addr v11, v12

    add-int/lit8 v12, v9, 0xd

    aget v12, p1, v12

    add-float/2addr v11, v12

    mul-float/2addr v11, v10

    add-float/2addr v6, v11

    add-int/lit8 v11, v9, 0x2

    aget v11, p1, v11

    mul-float/2addr v11, v2

    add-int/lit8 v12, v9, 0x6

    aget v12, p1, v12

    mul-float/2addr v12, v4

    add-float/2addr v11, v12

    add-int/lit8 v12, v9, 0xa

    aget v12, p1, v12

    mul-float/2addr v12, v3

    add-float/2addr v11, v12

    add-int/lit8 v9, v9, 0xe

    aget v9, p1, v9

    add-float/2addr v11, v9

    mul-float/2addr v11, v10

    add-float/2addr v7, v11

    :goto_2
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 16
    :cond_1
    invoke-virtual {p2, v5}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel$Part;->uv:[F

    mul-int/lit8 v4, v1, 0x2

    aget v3, v3, v4

    invoke-virtual {v2, v3}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel$Part;->uv:[F

    add-int/lit8 v4, v4, 0x1

    aget v3, v3, v4

    invoke-virtual {v2, v3}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move v2, v0

    :goto_3
    if-ge v2, v9, :cond_2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel$Part;->colors:[F

    mul-int/lit8 v4, v1, 0x4

    add-int/2addr v4, v2

    aget v3, v3, v4

    invoke-virtual {p2, v3}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 14
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 17
    :cond_3
    invoke-virtual {p2, v0}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 18
    return-void
.end method
