.class final Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Chunk;
.super Ljava/lang/Object;
.source "DragonQuestIVFacePolicy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Chunk"
.end annotation


# instance fields
.field final faceEnd:I

.field final faceStart:I

.field final first:I

.field final indices:Ljava/nio/ShortBuffer;

.field final vertices:I


# direct methods
.method constructor <init>(IIII)V
    .locals 0

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Chunk;->first:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Chunk;->vertices:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Chunk;->faceStart:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Chunk;->faceEnd:I

    mul-int/lit8 p2, p2, 0x2

    invoke-static {p2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->direct(I)Ljava/nio/ByteBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->asShortBuffer()Ljava/nio/ShortBuffer;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Chunk;->indices:Ljava/nio/ShortBuffer;

    return-void
.end method
