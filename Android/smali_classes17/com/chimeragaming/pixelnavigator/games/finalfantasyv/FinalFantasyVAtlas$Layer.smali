.class final Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Layer;
.super Ljava/lang/Object;
.source "FinalFantasyVAtlas.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Layer"
.end annotation


# instance fields
.field final image:Landroid/graphics/Bitmap;

.field final index:I

.field final parallaxX:I

.field final parallaxY:I

.field final priority:I


# direct methods
.method constructor <init>(Landroid/graphics/Bitmap;IIII)V
    .locals 0

    .line 244
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Layer;->image:Landroid/graphics/Bitmap;

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Layer;->index:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Layer;->priority:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Layer;->parallaxX:I

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Layer;->parallaxY:I

    return-void
.end method
