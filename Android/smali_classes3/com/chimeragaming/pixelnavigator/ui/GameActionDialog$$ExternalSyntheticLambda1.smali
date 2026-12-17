.class public final synthetic Lcom/chimeragaming/pixelnavigator/ui/GameActionDialog$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/app/Dialog;

.field public final synthetic f$1:Landroid/view/MenuItem;

.field public final synthetic f$2:Landroid/app/Activity;

.field public final synthetic f$3:Ljava/lang/Object;

.field public final synthetic f$4:Landroid/widget/PopupMenu$OnMenuItemClickListener;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Dialog;Landroid/view/MenuItem;Landroid/app/Activity;Ljava/lang/Object;Landroid/widget/PopupMenu$OnMenuItemClickListener;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameActionDialog$$ExternalSyntheticLambda1;->f$0:Landroid/app/Dialog;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/GameActionDialog$$ExternalSyntheticLambda1;->f$1:Landroid/view/MenuItem;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/GameActionDialog$$ExternalSyntheticLambda1;->f$2:Landroid/app/Activity;

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/GameActionDialog$$ExternalSyntheticLambda1;->f$3:Ljava/lang/Object;

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/ui/GameActionDialog$$ExternalSyntheticLambda1;->f$4:Landroid/widget/PopupMenu$OnMenuItemClickListener;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 6

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameActionDialog$$ExternalSyntheticLambda1;->f$0:Landroid/app/Dialog;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameActionDialog$$ExternalSyntheticLambda1;->f$1:Landroid/view/MenuItem;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/GameActionDialog$$ExternalSyntheticLambda1;->f$2:Landroid/app/Activity;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/GameActionDialog$$ExternalSyntheticLambda1;->f$3:Ljava/lang/Object;

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/GameActionDialog$$ExternalSyntheticLambda1;->f$4:Landroid/widget/PopupMenu$OnMenuItemClickListener;

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/GameActionDialog;->lambda$show$1(Landroid/app/Dialog;Landroid/view/MenuItem;Landroid/app/Activity;Ljava/lang/Object;Landroid/widget/PopupMenu$OnMenuItemClickListener;Landroid/view/View;)V

    return-void
.end method
