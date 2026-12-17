.class final Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$Part;
.super Ljava/lang/Object;
.source "FinalFantasyIVAtlas.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Part"
.end annotation


# instance fields
.field final image:Landroid/graphics/Bitmap;

.field final priority:I

.field final x:I

.field final y:I


# direct methods
.method constructor <init>(Landroid/graphics/Bitmap;III)V
    .locals 0

    .line 253
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$Part;->image:Landroid/graphics/Bitmap;

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$Part;->x:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$Part;->y:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$Part;->priority:I

    return-void
.end method
