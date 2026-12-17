.class final Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;
.super Ljava/lang/Object;
.source "FinalFantasyVAtlas.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "MapImage"
.end annotation


# instance fields
.field final backdropColor:I

.field final chests:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Chest;",
            ">;"
        }
    .end annotation
.end field

.field final height:I

.field final id:I

.field final image:Landroid/graphics/Bitmap;

.field final layers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Layer;",
            ">;"
        }
    .end annotation
.end field

.field final name:Ljava/lang/String;

.field final width:I


# direct methods
.method constructor <init>(IIILjava/lang/String;Landroid/graphics/Bitmap;Ljava/util/List;Ljava/util/List;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(III",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Layer;",
            ">;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$Chest;",
            ">;I)V"
        }
    .end annotation

    .line 248
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;->id:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;->width:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;->height:I

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;->name:Ljava/lang/String;

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;->image:Landroid/graphics/Bitmap;

    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;->layers:Ljava/util/List;

    iput-object p7, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;->chests:Ljava/util/List;

    iput p8, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVAtlas$MapImage;->backdropColor:I

    return-void
.end method
