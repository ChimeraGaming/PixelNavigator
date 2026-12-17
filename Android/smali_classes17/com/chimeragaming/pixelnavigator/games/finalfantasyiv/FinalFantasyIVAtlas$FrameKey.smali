.class final Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$FrameKey;
.super Ljava/lang/Object;
.source "FinalFantasyIVAtlas.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "FrameKey"
.end annotation


# instance fields
.field final geometry:[I

.field final hash:I

.field final palette:[B

.field final settings:I

.field final tiles:[B


# direct methods
.method constructor <init>([B[I[BI)V
    .locals 1

    .line 239
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$FrameKey;->tiles:[B

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$FrameKey;->geometry:[I

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$FrameKey;->palette:[B

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$FrameKey;->settings:I

    invoke-static {p1}, Ljava/util/Arrays;->hashCode([B)I

    move-result p1

    mul-int/lit8 p1, p1, 0x1f

    invoke-static {p2}, Ljava/util/Arrays;->hashCode([I)I

    move-result p2

    add-int/2addr p1, p2

    mul-int/lit8 p1, p1, 0x1f

    invoke-static {p3}, Ljava/util/Arrays;->hashCode([B)I

    move-result p2

    add-int/2addr p1, p2

    mul-int/lit8 p1, p1, 0x1f

    add-int/2addr p1, p4

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$FrameKey;->hash:I

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4

    .line 241
    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$FrameKey;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$FrameKey;

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$FrameKey;->settings:I

    iget v3, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$FrameKey;->settings:I

    if-ne v1, v3, :cond_2

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$FrameKey;->tiles:[B

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$FrameKey;->tiles:[B

    invoke-static {v1, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$FrameKey;->geometry:[I

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$FrameKey;->geometry:[I

    invoke-static {v1, v3}, Ljava/util/Arrays;->equals([I[I)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$FrameKey;->palette:[B

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$FrameKey;->palette:[B

    invoke-static {v1, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p1

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_2
    move v0, v2

    :goto_0
    return v0
.end method

.method public hashCode()I
    .locals 1

    .line 240
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$FrameKey;->hash:I

    return v0
.end method
