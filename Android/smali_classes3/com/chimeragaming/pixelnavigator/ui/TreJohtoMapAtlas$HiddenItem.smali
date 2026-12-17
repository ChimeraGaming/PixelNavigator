.class final Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$HiddenItem;
.super Ljava/lang/Object;
.source "TreJohtoMapAtlas.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "HiddenItem"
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

    .line 125
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 126
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$HiddenItem;->x:I

    .line 127
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$HiddenItem;->y:I

    .line 128
    iput p3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$HiddenItem;->flag:I

    .line 129
    iput p4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$HiddenItem;->itemId:I

    .line 130
    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$HiddenItem;->name:Ljava/lang/String;

    .line 131
    return-void
.end method
