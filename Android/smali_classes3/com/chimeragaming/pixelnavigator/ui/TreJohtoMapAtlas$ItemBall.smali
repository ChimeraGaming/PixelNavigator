.class final Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ItemBall;
.super Ljava/lang/Object;
.source "TreJohtoMapAtlas.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ItemBall"
.end annotation


# instance fields
.field final flag:I

.field final itemId:I

.field final name:Ljava/lang/String;

.field final x:I

.field final y:I


# direct methods
.method constructor <init>(IIIILjava/lang/String;)V
    .locals 0

    .line 110
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 111
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ItemBall;->x:I

    .line 112
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ItemBall;->y:I

    .line 113
    iput p3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ItemBall;->flag:I

    .line 114
    iput p4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ItemBall;->itemId:I

    .line 115
    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$ItemBall;->name:Ljava/lang/String;

    .line 116
    return-void
.end method
