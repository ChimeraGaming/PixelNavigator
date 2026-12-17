.class final Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Frame;
.super Ljava/lang/Object;
.source "FinalFantasyVIAtlas.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Frame"
.end annotation


# instance fields
.field final image:Landroid/graphics/Bitmap;

.field final parts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Part;",
            ">;"
        }
    .end annotation
.end field

.field final x:I

.field final y:I


# direct methods
.method constructor <init>(Landroid/graphics/Bitmap;IILjava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Bitmap;",
            "II",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Part;",
            ">;)V"
        }
    .end annotation

    .line 262
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Frame;->image:Landroid/graphics/Bitmap;

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Frame;->x:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Frame;->y:I

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Frame;->parts:Ljava/util/List;

    return-void
.end method
