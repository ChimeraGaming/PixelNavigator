.class Lcom/chimeragaming/pixelnavigator/ui/FaqDialog$1;
.super Landroid/widget/ScrollView;
.source "FaqDialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->show(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/app/Activity;)V
    .locals 0

    .line 49
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog$1;->val$activity:Landroid/app/Activity;

    invoke-direct {p0, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected onMeasure(II)V
    .locals 2

    .line 51
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog$1;->val$activity:Landroid/app/Activity;

    invoke-virtual {p2}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 52
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog$1;->val$activity:Landroid/app/Activity;

    const/16 v1, 0x78

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/FaqDialog;->access$000(Landroid/app/Activity;I)I

    move-result v0

    sub-int v0, p2, v0

    int-to-float p2, p2

    const v1, 0x3f333333    # 0.7f

    mul-float/2addr p2, v1

    .line 53
    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    .line 52
    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    .line 54
    const/high16 v0, -0x80000000

    invoke-static {p2, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    invoke-super {p0, p1, p2}, Landroid/widget/ScrollView;->onMeasure(II)V

    .line 56
    return-void
.end method
