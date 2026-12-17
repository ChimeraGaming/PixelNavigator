.class Lcom/chimeragaming/pixelnavigator/ui/UpdateApkChooser$1;
.super Landroid/widget/BaseAdapter;
.source "UpdateApkChooser.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/ui/UpdateApkChooser;->show(Landroid/app/Activity;Ljava/lang/Object;Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activity:Landroid/app/Activity;

.field final synthetic val$choices:Ljava/util/List;

.field final synthetic val$padding:I


# direct methods
.method constructor <init>(Ljava/util/List;Landroid/app/Activity;I)V
    .locals 0

    .line 49
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/UpdateApkChooser$1;->val$choices:Ljava/util/List;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/UpdateApkChooser$1;->val$activity:Landroid/app/Activity;

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/ui/UpdateApkChooser$1;->val$padding:I

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public areAllItemsEnabled()Z
    .locals 1

    .line 53
    const/4 v0, 0x0

    return v0
.end method

.method public getCount()I
    .locals 1

    .line 50
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UpdateApkChooser$1;->val$choices:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1

    .line 51
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UpdateApkChooser$1;->val$choices:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    .line 52
    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 4

    .line 56
    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/UpdateApkChooser$1;->val$choices:Ljava/util/List;

    invoke-interface {p3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chimeragaming/pixelnavigator/ui/ReleaseApkCatalog$Entry;

    .line 57
    instance-of p3, p2, Landroid/widget/TextView;

    if-eqz p3, :cond_0

    check-cast p2, Landroid/widget/TextView;

    goto :goto_0

    :cond_0
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/UpdateApkChooser$1;->val$activity:Landroid/app/Activity;

    const-string p3, ""

    const/high16 v0, 0x41800000    # 16.0f

    invoke-static {p2, p3, v0}, Lcom/chimeragaming/pixelnavigator/ui/UpdateApkChooser;->access$000(Landroid/app/Activity;Ljava/lang/String;F)Landroid/widget/TextView;

    move-result-object p2

    .line 58
    :goto_0
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/ReleaseApkCatalog$Entry;->name:Ljava/lang/String;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, "\n"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/ui/ReleaseApkCatalog$Entry;->detail()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 59
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/ui/ReleaseApkCatalog$Entry;->available()Z

    move-result p3

    if-eqz p3, :cond_1

    const/4 p3, -0x1

    goto :goto_1

    :cond_1
    const p3, -0x777778

    :goto_1
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 60
    iget p3, p0, Lcom/chimeragaming/pixelnavigator/ui/UpdateApkChooser$1;->val$padding:I

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UpdateApkChooser$1;->val$activity:Landroid/app/Activity;

    const/16 v1, 0xc

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/UpdateApkChooser;->access$100(Landroid/app/Activity;I)I

    move-result v0

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/ui/UpdateApkChooser$1;->val$padding:I

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/UpdateApkChooser$1;->val$activity:Landroid/app/Activity;

    invoke-static {v3, v1}, Lcom/chimeragaming/pixelnavigator/ui/UpdateApkChooser;->access$100(Landroid/app/Activity;I)I

    move-result v1

    invoke-virtual {p2, p3, v0, v2, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 61
    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/UpdateApkChooser$1;->val$activity:Landroid/app/Activity;

    const/16 v0, 0x40

    invoke-static {p3, v0}, Lcom/chimeragaming/pixelnavigator/ui/UpdateApkChooser;->access$100(Landroid/app/Activity;I)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setMinHeight(I)V

    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 62
    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setHorizontallyScrolling(Z)V

    .line 63
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/ReleaseApkCatalog$Entry;->name:Ljava/lang/String;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v0, ", "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/ui/ReleaseApkCatalog$Entry;->detail()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 64
    return-object p2
.end method

.method public isEnabled(I)Z
    .locals 1

    .line 54
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/UpdateApkChooser$1;->val$choices:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chimeragaming/pixelnavigator/ui/ReleaseApkCatalog$Entry;

    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/ui/ReleaseApkCatalog$Entry;->available()Z

    move-result p1

    return p1
.end method
