.class public final Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Frame;
.super Ljava/lang/Object;
.source "DragonQuestVTextureFrames.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Frame"
.end annotation


# instance fields
.field public final phase:I

.field public final pixels:I

.field final rgba:[B

.field public final source:I


# direct methods
.method constructor <init>(II[B)V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Frame;->source:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Frame;->phase:I

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Frame;->rgba:[B

    array-length p1, p3

    div-int/lit8 p1, p1, 0x4

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Frame;->pixels:I

    return-void
.end method


# virtual methods
.method public bytes()[B
    .locals 1

    .line 9
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Frame;->rgba:[B

    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    return-object v0
.end method

.method public rgba(Ljava/nio/ByteBuffer;)V
    .locals 5

    .line 10
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->capacity()I

    move-result v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Frame;->rgba:[B

    array-length v1, v1

    if-ne v0, v1, :cond_1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    move v1, v0

    :goto_0
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Frame;->rgba:[B

    array-length v2, v2

    if-ge v1, v2, :cond_0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Frame;->rgba:[B

    aget-byte v2, v2, v1

    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Frame;->rgba:[B

    add-int/lit8 v4, v1, 0x1

    aget-byte v3, v3, v4

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Frame;->rgba:[B

    add-int/lit8 v4, v1, 0x2

    aget-byte v3, v3, v4

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    move-result-object v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Frame;->rgba:[B

    add-int/lit8 v4, v1, 0x3

    aget-byte v3, v3, v4

    const/16 v4, 0xff

    and-int/2addr v3, v4

    mul-int/lit8 v3, v3, 0x2

    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    int-to-byte v3, v3

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    add-int/lit8 v1, v1, 0x4

    goto :goto_0

    :cond_0
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    return-void

    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Native texture buffer size"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
