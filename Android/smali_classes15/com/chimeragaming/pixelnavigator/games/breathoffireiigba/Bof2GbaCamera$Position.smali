.class final Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera$Position;
.super Ljava/lang/Object;
.source "Bof2GbaCamera.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Position"
.end annotation


# instance fields
.field final x:I

.field final y:I


# direct methods
.method constructor <init>(II)V
    .locals 0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera$Position;->x:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaCamera$Position;->y:I

    return-void
.end method
