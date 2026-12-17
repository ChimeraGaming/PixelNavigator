.class public final synthetic Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda16;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/app/Dialog;

.field public final synthetic f$1:Landroid/widget/TextView;

.field public final synthetic f$2:Landroid/widget/EditText;

.field public final synthetic f$3:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Dialog;Landroid/widget/TextView;Landroid/widget/EditText;Landroid/app/Activity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda16;->f$0:Landroid/app/Dialog;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda16;->f$1:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda16;->f$2:Landroid/widget/EditText;

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda16;->f$3:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda16;->f$0:Landroid/app/Dialog;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda16;->f$1:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda16;->f$2:Landroid/widget/EditText;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda16;->f$3:Landroid/app/Activity;

    invoke-static {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->lambda$signIn$9(Landroid/app/Dialog;Landroid/widget/TextView;Landroid/widget/EditText;Landroid/app/Activity;)V

    return-void
.end method
