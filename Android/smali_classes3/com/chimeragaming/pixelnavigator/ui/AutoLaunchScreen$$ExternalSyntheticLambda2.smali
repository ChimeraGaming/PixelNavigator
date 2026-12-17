.class public final synthetic Lcom/chimeragaming/pixelnavigator/ui/AutoLaunchScreen$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/chimeragaming/pixelnavigator/ui/DarkDropdown$OnSelect;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Landroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/AutoLaunchScreen$$ExternalSyntheticLambda2;->f$0:Landroid/app/Activity;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/AutoLaunchScreen$$ExternalSyntheticLambda2;->f$1:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final select(I)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/AutoLaunchScreen$$ExternalSyntheticLambda2;->f$0:Landroid/app/Activity;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/AutoLaunchScreen$$ExternalSyntheticLambda2;->f$1:Landroid/widget/TextView;

    invoke-static {v0, v1, p1}, Lcom/chimeragaming/pixelnavigator/ui/AutoLaunchScreen;->lambda$showChoices$2(Landroid/app/Activity;Landroid/widget/TextView;I)V

    return-void
.end method
