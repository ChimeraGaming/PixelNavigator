.class final Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion$FrameWork;
.super Ljava/lang/Object;
.source "TreJohtoNativeMotion.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "FrameWork"
.end annotation


# instance fields
.field final changedNpcs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;",
            ">;"
        }
    .end annotation
.end field

.field final generation:J

.field final oam:[B

.field final player:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

.field final playerSlot:I


# direct methods
.method constructor <init>(J[BILcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J[BI",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;",
            ">;)V"
        }
    .end annotation

    .line 639
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 640
    iput-wide p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion$FrameWork;->generation:J

    .line 641
    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion$FrameWork;->oam:[B

    .line 642
    iput p4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion$FrameWork;->playerSlot:I

    .line 643
    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion$FrameWork;->player:Lcom/chimeragaming/pixelnavigator/games/pokemonclover/GbaMapSprite;

    .line 644
    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMotion$FrameWork;->changedNpcs:Ljava/util/List;

    .line 645
    return-void
.end method
