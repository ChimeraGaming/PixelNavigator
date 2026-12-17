.class final Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ObjectEvent;
.super Ljava/lang/Object;
.source "TreJohtoMapAtlas.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ObjectEvent"
.end annotation


# instance fields
.field final flag:I

.field final graphicsId:I

.field final movementType:I

.field final x:I

.field final y:I


# direct methods
.method constructor <init>(IIIII)V
    .locals 0

    .line 161
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 162
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ObjectEvent;->x:I

    .line 163
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ObjectEvent;->y:I

    .line 164
    iput p3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ObjectEvent;->graphicsId:I

    .line 165
    iput p4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ObjectEvent;->movementType:I

    .line 166
    iput p5, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ObjectEvent;->flag:I

    .line 167
    return-void
.end method
