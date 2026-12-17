.class final Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Frame;
.super Ljava/lang/Object;
.source "DragonQuestIVEffectAssets.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Frame"
.end annotation


# instance fields
.field final duration:I

.field final first:I

.field final quads:[B

.field final x:I

.field final y:I


# direct methods
.method constructor <init>(IIII[B)V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Frame;->first:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Frame;->duration:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Frame;->x:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Frame;->y:I

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Frame;->quads:[B

    return-void
.end method
