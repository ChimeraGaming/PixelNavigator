.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Treasure;
.super Ljava/lang/Object;
.source "Bof1GbaMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Treasure"
.end annotation


# instance fields
.field public final flagBit:I

.field public final flagByte:I

.field public final openedTiles:Z

.field public final width:I

.field public final x:I

.field public final y:I


# direct methods
.method public constructor <init>(IIIIZZ)V
    .locals 0

    .line 222
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Treasure;->x:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Treasure;->y:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Treasure;->flagByte:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Treasure;->flagBit:I

    if-eqz p5, :cond_0

    const/16 p1, 0x20

    goto :goto_0

    :cond_0
    const/16 p1, 0x10

    :goto_0
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Treasure;->width:I

    iput-boolean p6, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Treasure;->openedTiles:Z

    return-void
.end method
