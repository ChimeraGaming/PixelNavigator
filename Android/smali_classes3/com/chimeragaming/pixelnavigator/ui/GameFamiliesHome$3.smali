.class Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$3;
.super Ljava/lang/Object;
.source "GameFamiliesHome.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->showFamily(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 532
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;)I
    .locals 2

    .line 534
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->id:Ljava/lang/String;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->name:Ljava/lang/String;

    iget-object v1, p2, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->id:Ljava/lang/String;

    iget-object p2, p2, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->name:Ljava/lang/String;

    invoke-static {v0, p1, v1, p2}, Lcom/chimeragaming/pixelnavigator/ui/LibraryOrder;->compareGames(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 532
    check-cast p1, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;

    check-cast p2, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;

    invoke-virtual {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$3;->compare(Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;)I

    move-result p1

    return p1
.end method
