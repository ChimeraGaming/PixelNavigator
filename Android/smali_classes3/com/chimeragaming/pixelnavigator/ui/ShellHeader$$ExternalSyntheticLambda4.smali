.class public final synthetic Lcom/chimeragaming/pixelnavigator/ui/ShellHeader$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;ZLjava/lang/Object;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader$$ExternalSyntheticLambda4;->f$0:Landroid/app/Activity;

    iput-boolean p2, p0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader$$ExternalSyntheticLambda4;->f$1:Z

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader$$ExternalSyntheticLambda4;->f$2:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader$$ExternalSyntheticLambda4;->f$0:Landroid/app/Activity;

    iget-boolean v1, p0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader$$ExternalSyntheticLambda4;->f$1:Z

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader$$ExternalSyntheticLambda4;->f$2:Ljava/lang/Object;

    invoke-static {v0, v1, v2, p1}, Lcom/chimeragaming/pixelnavigator/ui/ShellHeader;->lambda$bindGameTap$3(Landroid/app/Activity;ZLjava/lang/Object;Landroid/view/View;)V

    return-void
.end method
