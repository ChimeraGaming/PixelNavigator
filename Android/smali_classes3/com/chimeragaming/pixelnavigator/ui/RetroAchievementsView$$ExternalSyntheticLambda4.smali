.class public final synthetic Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final synthetic f$1:Landroid/widget/TextView;

.field public final synthetic f$2:Lorg/json/JSONObject;

.field public final synthetic f$3:Landroid/widget/TextView;

.field public final synthetic f$4:Landroid/app/Activity;

.field public final synthetic f$5:Landroid/widget/ListView;

.field public final synthetic f$6:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/widget/TextView;Lorg/json/JSONObject;Landroid/widget/TextView;Landroid/app/Activity;Landroid/widget/ListView;Landroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$$ExternalSyntheticLambda4;->f$0:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$$ExternalSyntheticLambda4;->f$1:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$$ExternalSyntheticLambda4;->f$2:Lorg/json/JSONObject;

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$$ExternalSyntheticLambda4;->f$3:Landroid/widget/TextView;

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$$ExternalSyntheticLambda4;->f$4:Landroid/app/Activity;

    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$$ExternalSyntheticLambda4;->f$5:Landroid/widget/ListView;

    iput-object p7, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$$ExternalSyntheticLambda4;->f$6:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$$ExternalSyntheticLambda4;->f$0:Ljava/util/concurrent/atomic/AtomicBoolean;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$$ExternalSyntheticLambda4;->f$1:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$$ExternalSyntheticLambda4;->f$2:Lorg/json/JSONObject;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$$ExternalSyntheticLambda4;->f$3:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$$ExternalSyntheticLambda4;->f$4:Landroid/app/Activity;

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$$ExternalSyntheticLambda4;->f$5:Landroid/widget/ListView;

    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView$$ExternalSyntheticLambda4;->f$6:Landroid/widget/TextView;

    invoke-static/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsView;->lambda$show$4(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/widget/TextView;Lorg/json/JSONObject;Landroid/widget/TextView;Landroid/app/Activity;Landroid/widget/ListView;Landroid/widget/TextView;)V

    return-void
.end method
