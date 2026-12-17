.class public final Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;
.super Ljava/lang/Object;
.source "ZeroSprites.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Drawing"
.end annotation


# instance fields
.field public final hp:I

.field public final image:Landroid/graphics/Bitmap;

.field public final item:Z

.field public final left:I

.field public final maxHp:I

.field public final name:Ljava/lang/String;

.field public final player:Z

.field public final rotation:I

.field public final scaling:I

.field public final slot:I

.field public final status:I

.field public final top:I

.field public final visibleTop:I

.field public final x:F

.field public final y:F


# direct methods
.method constructor <init>(Landroid/graphics/Bitmap;FFIIIIIIZZLjava/lang/String;III)V
    .locals 0

    .line 167
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 168
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;->image:Landroid/graphics/Bitmap;

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;->x:F

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;->y:F

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;->left:I

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;->top:I

    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;->visibleTop:I

    iput p7, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;->slot:I

    iput p8, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;->hp:I

    iput p9, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;->maxHp:I

    .line 169
    iput-boolean p10, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;->item:Z

    iput-boolean p11, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;->player:Z

    iput-object p12, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;->name:Ljava/lang/String;

    iput p13, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;->status:I

    iput p14, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;->scaling:I

    iput p15, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Drawing;->rotation:I

    .line 170
    return-void
.end method
