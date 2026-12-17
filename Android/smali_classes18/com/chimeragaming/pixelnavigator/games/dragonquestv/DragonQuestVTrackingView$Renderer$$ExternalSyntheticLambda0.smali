.class public final synthetic Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Textures;


# instance fields
.field public final synthetic f$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;


# direct methods
.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer$$ExternalSyntheticLambda0;->f$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;

    return-void
.end method


# virtual methods
.method public final load(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTrackingView$Renderer$$ExternalSyntheticLambda0;->f$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;

    invoke-virtual {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVAtlas;->texture(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method
