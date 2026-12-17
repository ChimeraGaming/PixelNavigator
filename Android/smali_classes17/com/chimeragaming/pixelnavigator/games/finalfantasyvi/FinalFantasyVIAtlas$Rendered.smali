.class final Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Rendered;
.super Ljava/lang/Object;
.source "FinalFantasyVIAtlas.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Rendered"
.end annotation


# instance fields
.field final image:Landroid/graphics/Bitmap;

.field final layers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Layer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroid/graphics/Bitmap;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Bitmap;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Layer;",
            ">;)V"
        }
    .end annotation

    .line 212
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Rendered;->image:Landroid/graphics/Bitmap;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIAtlas$Rendered;->layers:Ljava/util/List;

    return-void
.end method
