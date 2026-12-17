.class public final Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;
.super Ljava/lang/Object;
.source "MegaManBn1Sprites.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Drawing"
.end annotation


# instance fields
.field public final id:I

.field public final image:Landroid/graphics/Bitmap;

.field public final item:Z

.field public final left:I

.field public final player:Z

.field public final top:I

.field public final x:I

.field public final y:I


# direct methods
.method constructor <init>(IIIIILandroid/graphics/Bitmap;ZZ)V
    .locals 0

    .line 638
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->id:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->x:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->y:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->left:I

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->top:I

    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->image:Landroid/graphics/Bitmap;

    iput-boolean p7, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->player:Z

    iput-boolean p8, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Drawing;->item:Z

    return-void
.end method
