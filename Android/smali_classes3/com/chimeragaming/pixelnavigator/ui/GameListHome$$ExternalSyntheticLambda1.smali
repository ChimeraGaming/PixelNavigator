.class public final synthetic Lcom/chimeragaming/pixelnavigator/ui/GameListHome$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/AdapterView$OnItemLongClickListener;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$$ExternalSyntheticLambda1;->f$0:Landroid/app/Activity;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$$ExternalSyntheticLambda1;->f$1:Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;

    return-void
.end method


# virtual methods
.method public final onItemLongClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)Z
    .locals 7

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$$ExternalSyntheticLambda1;->f$0:Landroid/app/Activity;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$$ExternalSyntheticLambda1;->f$1:Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move-wide v5, p4

    invoke-static/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->lambda$create$1(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;Landroid/widget/AdapterView;Landroid/view/View;IJ)Z

    move-result p1

    return p1
.end method
