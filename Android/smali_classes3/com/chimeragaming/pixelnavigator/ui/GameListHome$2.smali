.class Lcom/chimeragaming/pixelnavigator/ui/GameListHome$2;
.super Ljava/lang/Object;
.source "GameListHome.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->create(Landroid/app/Activity;Ljava/util/List;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$adapter:Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;

.field final synthetic val$clear:Landroid/widget/TextView;

.field final synthetic val$count:Landroid/widget/TextView;

.field final synthetic val$list:Landroid/widget/ListView;

.field final synthetic val$saved:Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Memory;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Memory;Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/ListView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 125
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$2;->val$saved:Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Memory;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$2;->val$adapter:Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$2;->val$count:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$2;->val$clear:Landroid/widget/TextView;

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$2;->val$list:Landroid/widget/ListView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0

    .line 125
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 125
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 125
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$2;->val$saved:Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Memory;

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p2, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Memory;->query:Ljava/lang/String;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$2;->val$saved:Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Memory;

    const/4 p2, 0x0

    iput p2, p1, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Memory;->first:I

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$2;->val$saved:Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Memory;

    iput p2, p1, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Memory;->top:I

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$2;->val$adapter:Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;

    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$2;->val$saved:Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Memory;

    iget-object p3, p3, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Memory;->query:Ljava/lang/String;

    invoke-virtual {p1, p3}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;->filter(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$2;->val$count:Landroid/widget/TextView;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$2;->val$adapter:Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;

    invoke-virtual {p4}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;->getCount()I

    move-result p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string p4, " results"

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$2;->val$clear:Landroid/widget/TextView;

    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$2;->val$saved:Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Memory;

    iget-object p3, p3, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Memory;->query:Ljava/lang/String;

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_0

    const/16 p3, 0x8

    goto :goto_0

    :cond_0
    move p3, p2

    :goto_0
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$2;->val$list:Landroid/widget/ListView;

    invoke-virtual {p1, p2}, Landroid/widget/ListView;->setSelection(I)V

    return-void
.end method
