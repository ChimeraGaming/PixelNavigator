.class public final synthetic Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# direct methods
.method public synthetic constructor <init>()V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 0
    check-cast p1, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;

    check-cast p2, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Games;->lambda$new$0(Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Game;)I

    move-result p1

    return p1
.end method
