.class public final synthetic Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVState$Memory;


# instance fields
.field public final synthetic f$0:Ljava/util/Map;


# direct methods
.method public synthetic constructor <init>(Ljava/util/Map;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory$$ExternalSyntheticLambda0;->f$0:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public final read(II)[B
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory$$ExternalSyntheticLambda0;->f$0:Ljava/util/Map;

    invoke-static {v0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMemory;->lambda$readField$0(Ljava/util/Map;II)[B

    move-result-object p1

    return-object p1
.end method
