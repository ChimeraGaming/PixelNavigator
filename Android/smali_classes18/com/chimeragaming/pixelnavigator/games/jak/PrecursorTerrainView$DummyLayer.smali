.class final Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$DummyLayer;
.super Ljava/lang/Object;
.source "PrecursorTerrainView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "DummyLayer"
.end annotation


# instance fields
.field final dummies:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Dummy;",
            ">;"
        }
    .end annotation
.end field

.field final path:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$Dummy;",
            ">;)V"
        }
    .end annotation

    .line 243
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 244
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$DummyLayer;->path:Ljava/lang/String;

    .line 245
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorTerrainView$DummyLayer;->dummies:Ljava/util/List;

    .line 246
    return-void
.end method
