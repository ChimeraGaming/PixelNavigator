.class public final Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Chunk;
.super Ljava/lang/Object;
.source "FinalFantasyIVState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Chunk"
.end annotation


# instance fields
.field public final flags:I

.field public final flipX:Z

.field public final flipY:Z

.field public final tile:I

.field public final x:I

.field public final y:I


# direct methods
.method constructor <init>(III)V
    .locals 1

    .line 257
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Chunk;->x:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Chunk;->y:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Chunk;->flags:I

    and-int/lit16 p1, p3, 0x3ff

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Chunk;->tile:I

    and-int/lit16 p1, p3, 0x4000

    const/4 p2, 0x1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    move p1, p2

    goto :goto_0

    :cond_0
    move p1, v0

    :goto_0
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Chunk;->flipX:Z

    const p1, 0x8000

    and-int/2addr p1, p3

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    move p2, v0

    :goto_1
    iput-boolean p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVState$Chunk;->flipY:Z

    return-void
.end method
