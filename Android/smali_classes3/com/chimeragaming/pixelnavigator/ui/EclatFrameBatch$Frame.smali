.class final Lcom/chimeragaming/pixelnavigator/ui/EclatFrameBatch$Frame;
.super Ljava/lang/Object;
.source "EclatFrameBatch.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/EclatFrameBatch;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Frame"
.end annotation


# instance fields
.field final attr0:I

.field final attr1:I

.field final attr2:I

.field final height:I

.field final signature:I

.field final sprite:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

.field final start:I

.field final width:I


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;IIIIIII)V
    .locals 0

    .line 140
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 141
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/EclatFrameBatch$Frame;->sprite:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    .line 142
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/EclatFrameBatch$Frame;->attr0:I

    .line 143
    iput p3, p0, Lcom/chimeragaming/pixelnavigator/ui/EclatFrameBatch$Frame;->attr1:I

    .line 144
    iput p4, p0, Lcom/chimeragaming/pixelnavigator/ui/EclatFrameBatch$Frame;->attr2:I

    .line 145
    iput p5, p0, Lcom/chimeragaming/pixelnavigator/ui/EclatFrameBatch$Frame;->width:I

    .line 146
    iput p6, p0, Lcom/chimeragaming/pixelnavigator/ui/EclatFrameBatch$Frame;->height:I

    .line 147
    iput p7, p0, Lcom/chimeragaming/pixelnavigator/ui/EclatFrameBatch$Frame;->start:I

    .line 148
    iput p8, p0, Lcom/chimeragaming/pixelnavigator/ui/EclatFrameBatch$Frame;->signature:I

    .line 149
    return-void
.end method
