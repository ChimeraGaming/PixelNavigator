.class final Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;
.super Landroid/widget/BaseAdapter;
.source "GameListHome.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/GameListHome;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Games"
.end annotation


# instance fields
.field final activity:Landroid/app/Activity;

.field final all:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;",
            ">;"
        }
    .end annotation
.end field

.field final compact:Z

.field final keys:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final systems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final titles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final visible:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroid/app/Activity;Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;",
            ">;)V"
        }
    .end annotation

    .line 96
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 95
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;->visible:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;->keys:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;->systems:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;->titles:Ljava/util/List;

    .line 97
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;->activity:Landroid/app/Activity;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/ThorScreen;->bottomLayout(Landroid/app/Activity;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;->compact:Z

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;->all:Ljava/util/List;

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;->all:Ljava/util/List;

    new-instance p2, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games$$ExternalSyntheticLambda0;

    invoke-direct {p2}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p1, p2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 98
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;->all:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;->titles:Ljava/util/List;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p2, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->name:Ljava/lang/String;

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;->keys:Ljava/util/List;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p2, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->name:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p2, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->category:Ljava/lang/String;

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->familyName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p2, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->system:Ljava/lang/String;

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/ui/TopPlaytimePage;->systemName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p2, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->system:Ljava/lang/String;

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->access$700(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;->systems:Ljava/util/List;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object p2, p2, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->system:Ljava/lang/String;

    invoke-static {p2}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->access$700(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_0

    :cond_0
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;->visible:Ljava/util/List;

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;->all:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 99
    return-void
.end method

.method static synthetic lambda$new$0(Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;)I
    .locals 2

    .line 97
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->id:Ljava/lang/String;

    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->name:Ljava/lang/String;

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->id:Ljava/lang/String;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->name:Ljava/lang/String;

    invoke-static {v0, p0, v1, p1}, Lcom/chimeragaming/pixelnavigator/ui/LibraryOrder;->compareGames(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method


# virtual methods
.method filter(Ljava/lang/String;)V
    .locals 8

    .line 101
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    new-array p1, v1, [Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string v0, " +"

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    :goto_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;->visible:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 102
    move v0, v1

    :goto_1
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;->all:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_6

    array-length v2, p1

    move v3, v1

    :goto_2
    if-ge v3, v2, :cond_4

    aget-object v4, p1, v3

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome;->access$800(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;->systems:Ljava/util/List;

    invoke-interface {v5, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, " "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_3

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;->titles:Ljava/util/List;

    invoke-interface {v5, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_3

    :cond_1
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;->keys:Ljava/util/List;

    invoke-interface {v5, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v5, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_3

    :cond_2
    move v2, v1

    goto :goto_4

    :cond_3
    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_4
    const/4 v2, 0x1

    :goto_4
    if-eqz v2, :cond_5

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;->visible:Ljava/util/List;

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;->all:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_1

    :cond_6
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;->notifyDataSetChanged()V

    .line 103
    return-void
.end method

.method public getCount()I
    .locals 1

    .line 104
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;->visible:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItem(I)Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;
    .locals 1

    .line 105
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;->visible:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;

    return-object p1
.end method

.method public bridge synthetic getItem(I)Ljava/lang/Object;
    .locals 0

    .line 94
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;->getItem(I)Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    .line 106
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;->all:Ljava/util/List;

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;->getItem(I)Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1

    .line 108
    if-nez p2, :cond_0

    new-instance p2, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Row;

    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;->activity:Landroid/app/Activity;

    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;->compact:Z

    invoke-direct {p2, p3, v0}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Row;-><init>(Landroid/app/Activity;Z)V

    iget-object p3, p2, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Row;->view:Landroid/widget/LinearLayout;

    invoke-virtual {p3, p2}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Row;

    :goto_0
    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;->activity:Landroid/app/Activity;

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;->getItem(I)Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;

    move-result-object p1

    invoke-virtual {p2, p3, p1}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Row;->bind(Landroid/app/Activity;Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;)V

    iget-object p1, p2, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Row;->view:Landroid/widget/LinearLayout;

    return-object p1
.end method
