.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexPanel;
.super Ljava/lang/Object;
.field private final panel:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;
    invoke-direct {v0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;-><init>(Landroid/content/Context;)V
    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexPanel;->panel:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;
    return-void
.end method
.method public final draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveBattle;I)V
    .locals 1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexPanel;->panel:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;
    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;Ljava/lang/Object;I)V
    return-void
.end method
.method public final handles(Landroid/view/MotionEvent;I)Z
    .locals 1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVBattleDexPanel;->panel:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;
    invoke-virtual {v0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattlePanel;->handles(Landroid/view/MotionEvent;I)Z
    move-result v0
    return v0
.end method
