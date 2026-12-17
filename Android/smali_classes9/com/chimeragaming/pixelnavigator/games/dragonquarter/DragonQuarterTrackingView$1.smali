.class Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$1;
.super Ljava/util/LinkedHashMap;
.source "DragonQuarterTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/LinkedHashMap<",
        "Ljava/lang/String;",
        "Landroid/graphics/Bitmap;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;IFZ)V
    .locals 0

    .line 59
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView;

    invoke-direct {p0, p2, p3, p4}, Ljava/util/LinkedHashMap;-><init>(IFZ)V

    return-void
.end method


# virtual methods
.method protected removeEldestEntry(Ljava/util/Map$Entry;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;)Z"
        }
    .end annotation

    .line 60
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterTrackingView$1;->size()I

    move-result p1

    const/4 v0, 0x4

    if-le p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
