.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Sprite;
.super Ljava/lang/Object;
.source "Bof1GbaMap.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Sprite"
.end annotation


# instance fields
.field public final height:I

.field public final pixels:[I

.field public final width:I

.field public final x:I

.field public final y:I


# direct methods
.method constructor <init>(IIII[I)V
    .locals 0

    .line 218
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Sprite;->x:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Sprite;->y:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Sprite;->width:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Sprite;->height:I

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffiregba/Bof1GbaMap$Sprite;->pixels:[I

    return-void
.end method
