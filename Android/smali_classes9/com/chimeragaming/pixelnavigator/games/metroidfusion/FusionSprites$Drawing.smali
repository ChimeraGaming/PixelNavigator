.class public final Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;
.super Ljava/lang/Object;
.source "FusionSprites.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;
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

    .line 166
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 167
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;->image:Landroid/graphics/Bitmap;

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;->x:F

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;->y:F

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;->left:I

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;->top:I

    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;->visibleTop:I

    iput p7, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;->slot:I

    iput p8, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;->hp:I

    iput p9, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;->maxHp:I

    .line 168
    iput-boolean p10, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;->item:Z

    iput-boolean p11, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;->player:Z

    iput-object p12, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;->name:Ljava/lang/String;

    iput p13, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;->status:I

    iput p14, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;->scaling:I

    iput p15, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Drawing;->rotation:I

    .line 169
    return-void
.end method
