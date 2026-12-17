.class final Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Part;
.super Ljava/lang/Object;
.source "FinalFantasyVAtlas.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Part"
.end annotation


# instance fields
.field final image:Landroid/graphics/Bitmap;

.field final priority:I

.field final semiTransparent:Z

.field final x:I

.field final y:I


# direct methods
.method constructor <init>(Landroid/graphics/Bitmap;IIIZ)V
    .locals 0

    .line 256
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Part;->image:Landroid/graphics/Bitmap;

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Part;->x:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Part;->y:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Part;->priority:I

    iput-boolean p5, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Part;->semiTransparent:Z

    return-void
.end method
