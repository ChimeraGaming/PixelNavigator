.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;
.super Ljava/lang/Object;
.source "Bof1GbaMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Bounds"
.end annotation


# instance fields
.field public final height:I

.field public final width:I

.field public final x:I

.field public final y:I


# direct methods
.method public constructor <init>(IIII)V
    .locals 0

    .line 209
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->x:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->y:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->width:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->height:I

    return-void
.end method


# virtual methods
.method public contains(II)Z
    .locals 2

    .line 210
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->x:I

    if-lt p1, v0, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->y:I

    if-lt p2, v0, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->x:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->width:I

    add-int/2addr v0, v1

    if-ge p1, v0, :cond_0

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->y:I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;->height:I

    add-int/2addr p1, v0

    if-ge p2, p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
