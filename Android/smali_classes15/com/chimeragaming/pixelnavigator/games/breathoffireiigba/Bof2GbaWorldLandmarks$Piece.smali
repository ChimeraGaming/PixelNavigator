.class final Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Piece;
.super Ljava/lang/Object;
.source "Bof2GbaWorldLandmarks.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Piece"
.end annotation


# instance fields
.field final flipX:Z

.field final flipY:Z

.field final tile:I

.field final x:I

.field final y:I


# direct methods
.method constructor <init>(IIIZZ)V
    .locals 0

    .line 147
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 148
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Piece;->x:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Piece;->y:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Piece;->tile:I

    iput-boolean p4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Piece;->flipX:Z

    iput-boolean p5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaWorldLandmarks$Piece;->flipY:Z

    .line 149
    return-void
.end method
