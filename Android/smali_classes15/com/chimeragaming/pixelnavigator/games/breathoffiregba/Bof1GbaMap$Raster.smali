.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Raster;
.super Ljava/lang/Object;
.source "Bof1GbaMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Raster"
.end annotation


# instance fields
.field public final back:[I

.field public final bounds:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;

.field public final front:[I

.field public final height:I

.field public final width:I


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;II[I[I)V
    .locals 0

    .line 214
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Raster;->bounds:Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Bounds;

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Raster;->width:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Raster;->height:I

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Raster;->back:[I

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Raster;->front:[I

    return-void
.end method
