.class final Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Definition;
.super Ljava/lang/Object;
.source "DragonQuestIVEffectAssets.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Definition"
.end annotation


# instance fields
.field final frames:[Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Frame;

.field final header:I

.field final table:I

.field final texture:Ljava/lang/String;


# direct methods
.method constructor <init>(II[Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Frame;Ljava/lang/String;)V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Definition;->header:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Definition;->table:I

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Definition;->frames:[Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Frame;

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Definition;->texture:Ljava/lang/String;

    return-void
.end method
