.class Lcom/chimeragaming/pixelnavigator/ui/GameListHome$1;
.super Ljava/lang/Object;
.source "GameListHome.java"

# interfaces
.implements Landroid/widget/AbsListView$OnScrollListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->create(Landroid/app/Activity;Ljava/util/List;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$saved:Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Memory;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Memory;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 124
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$1;->val$saved:Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Memory;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onScroll(Landroid/widget/AbsListView;III)V
    .locals 0

    .line 124
    invoke-virtual {p1}, Landroid/widget/AbsListView;->isAttachedToWindow()Z

    move-result p3

    if-nez p3, :cond_0

    return-void

    :cond_0
    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$1;->val$saved:Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Memory;

    iput p2, p3, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Memory;->first:I

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/AbsListView;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$1;->val$saved:Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Memory;

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result p2

    :goto_0
    iput p2, p3, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Memory;->top:I

    return-void
.end method

.method public onScrollStateChanged(Landroid/widget/AbsListView;I)V
    .locals 0

    .line 124
    return-void
.end method
