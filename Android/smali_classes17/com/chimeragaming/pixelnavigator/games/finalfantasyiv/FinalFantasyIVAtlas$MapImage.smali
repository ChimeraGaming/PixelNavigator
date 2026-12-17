.class final Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$MapImage;
.super Ljava/lang/Object;
.source "FinalFantasyIVAtlas.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "MapImage"
.end annotation


# instance fields
.field final chests:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$Chest;",
            ">;"
        }
    .end annotation
.end field

.field final foreground:Landroid/graphics/Bitmap;

.field final height:I

.field final id:I

.field final name:Ljava/lang/String;

.field final terrain:Landroid/graphics/Bitmap;

.field final width:I


# direct methods
.method constructor <init>(IIILjava/lang/String;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(III",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            "Landroid/graphics/Bitmap;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$Chest;",
            ">;)V"
        }
    .end annotation

    .line 245
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$MapImage;->id:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$MapImage;->width:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$MapImage;->height:I

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$MapImage;->name:Ljava/lang/String;

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$MapImage;->terrain:Landroid/graphics/Bitmap;

    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$MapImage;->foreground:Landroid/graphics/Bitmap;

    iput-object p7, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$MapImage;->chests:Ljava/util/List;

    return-void
.end method
