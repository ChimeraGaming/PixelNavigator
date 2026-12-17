.class final Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;
.super Ljava/lang/Object;
.source "MegaManBn1Sprites.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Snapshot"
.end annotation


# instance fields
.field final graphics:[B

.field final graphicsStart:I

.field final owned:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final palette:[B

.field final parts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;",
            ">;"
        }
    .end annotation
.end field

.field final x:I

.field final y:I


# direct methods
.method constructor <init>(III[B[BLjava/util/List;Ljava/util/Set;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(III[B[B",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Part;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 642
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->x:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->y:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->graphicsStart:I

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->graphics:[B

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->palette:[B

    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->parts:Ljava/util/List;

    iput-object p7, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites$Snapshot;->owned:Ljava/util/Set;

    return-void
.end method
