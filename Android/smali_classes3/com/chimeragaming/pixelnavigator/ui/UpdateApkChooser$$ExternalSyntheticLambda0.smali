.class public final synthetic Lcom/chimeragaming/pixelnavigator/ui/UpdateApkChooser$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# instance fields
.field public final synthetic f$0:Ljava/lang/Object;

.field public final synthetic f$1:Ljava/util/List;

.field public final synthetic f$2:Landroid/app/Dialog;

.field public final synthetic f$3:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/util/List;Landroid/app/Dialog;Landroid/app/Activity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UpdateApkChooser$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/UpdateApkChooser$$ExternalSyntheticLambda0;->f$1:Ljava/util/List;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/UpdateApkChooser$$ExternalSyntheticLambda0;->f$2:Landroid/app/Dialog;

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/UpdateApkChooser$$ExternalSyntheticLambda0;->f$3:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 9

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UpdateApkChooser$$ExternalSyntheticLambda0;->f$0:Ljava/lang/Object;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/UpdateApkChooser$$ExternalSyntheticLambda0;->f$1:Ljava/util/List;

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/UpdateApkChooser$$ExternalSyntheticLambda0;->f$2:Landroid/app/Dialog;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/UpdateApkChooser$$ExternalSyntheticLambda0;->f$3:Landroid/app/Activity;

    move-object v4, p1

    move-object v5, p2

    move v6, p3

    move-wide v7, p4

    invoke-static/range {v0 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/UpdateApkChooser;->lambda$show$0(Ljava/lang/Object;Ljava/util/List;Landroid/app/Dialog;Landroid/app/Activity;Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    return-void
.end method
