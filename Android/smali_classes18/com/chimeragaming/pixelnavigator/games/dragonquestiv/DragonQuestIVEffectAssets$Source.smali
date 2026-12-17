.class final Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Source;
.super Ljava/lang/Object;
.source "DragonQuestIVEffectAssets.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Source"
.end annotation


# instance fields
.field final definitions:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Definition;",
            ">;"
        }
    .end annotation
.end field

.field final textures:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field final trig:[B


# direct methods
.method constructor <init>(Ljava/util/Map;Ljava/util/Map;[B)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Definition;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;[B)V"
        }
    .end annotation

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Source;->definitions:Ljava/util/Map;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Source;->textures:Ljava/util/Map;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Source;->trig:[B

    return-void
.end method
