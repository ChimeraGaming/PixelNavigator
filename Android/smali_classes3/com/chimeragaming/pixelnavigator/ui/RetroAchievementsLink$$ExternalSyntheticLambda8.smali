.class public final synthetic Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field public final synthetic f$0:Landroid/widget/EditText;

.field public final synthetic f$1:Landroid/widget/EditText;

.field public final synthetic f$2:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/EditText;Landroid/widget/EditText;Ljava/lang/Runnable;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda8;->f$0:Landroid/widget/EditText;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda8;->f$1:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda8;->f$2:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final onDismiss(Landroid/content/DialogInterface;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda8;->f$0:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda8;->f$1:Landroid/widget/EditText;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink$$ExternalSyntheticLambda8;->f$2:Ljava/lang/Runnable;

    invoke-static {v0, v1, v2, p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroAchievementsLink;->lambda$signIn$6(Landroid/widget/EditText;Landroid/widget/EditText;Ljava/lang/Runnable;Landroid/content/DialogInterface;)V

    return-void
.end method
