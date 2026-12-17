.class public final synthetic Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$$ExternalSyntheticLambda5;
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
    check-cast p1, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;

    check-cast p2, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;->lambda$hubFamilies$4(Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;)I

    move-result p1

    return p1
.end method
