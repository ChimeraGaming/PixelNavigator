.class Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$1;
.super Ljava/util/LinkedHashMap;
.source "Bof2GbaOffscreenActors.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/LinkedHashMap<",
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;",
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Sprite;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;IFZ)V
    .locals 0

    .line 33
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors;

    invoke-direct {p0, p2, p3, p4}, Ljava/util/LinkedHashMap;-><init>(IFZ)V

    return-void
.end method


# virtual methods
.method protected removeEldestEntry(Ljava/util/Map$Entry;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map$Entry<",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Key;",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Sprite;",
            ">;)Z"
        }
    .end annotation

    .line 35
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$1;->size()I

    move-result v0

    const/16 v1, 0x80

    if-gt v0, v1, :cond_0

    const/4 p1, 0x0

    return p1

    .line 36
    :cond_0
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Sprite;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaOffscreenActors$Sprite;->image:Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    const/4 p1, 0x1

    return p1
.end method
