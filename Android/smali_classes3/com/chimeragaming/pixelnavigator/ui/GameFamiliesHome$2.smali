.class Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$2;
.super Ljava/lang/Object;
.source "GameFamiliesHome.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->history(Landroid/app/Activity;Landroid/widget/LinearLayout;Ljava/util/List;Z)Landroid/view/View;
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

    .line 322
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;)I
    .locals 4

    .line 324
    iget-wide v0, p2, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->playtime:J

    iget-wide v2, p1, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->playtime:J

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Long;->compare(JJ)I

    move-result v0

    .line 325
    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->name:Ljava/lang/String;

    iget-object p2, p2, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;->name:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v0

    :goto_0
    return v0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 322
    check-cast p1, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;

    check-cast p2, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;

    invoke-virtual {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$2;->compare(Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;)I

    move-result p1

    return p1
.end method
