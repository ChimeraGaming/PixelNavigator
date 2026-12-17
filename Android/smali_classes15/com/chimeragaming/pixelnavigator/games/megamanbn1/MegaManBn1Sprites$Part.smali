.class final Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;
.super Ljava/lang/Object;
.source "MegaManBn1Sprites.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Part"
.end annotation


# instance fields
.field final flipX:Z

.field final flipY:Z

.field final height:I

.field final index:I

.field final palette:I

.field final tile:I

.field final width:I

.field final x:I

.field final y:I


# direct methods
.method constructor <init>(IIIIIIIZZ)V
    .locals 0

    .line 646
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->index:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->x:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->y:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->width:I

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->height:I

    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->tile:I

    iput p7, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->palette:I

    iput-boolean p8, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->flipX:Z

    iput-boolean p9, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;->flipY:Z

    return-void
.end method
