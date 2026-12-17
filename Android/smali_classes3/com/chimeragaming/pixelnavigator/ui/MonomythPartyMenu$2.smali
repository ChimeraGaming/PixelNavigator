.class Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu$2;
.super Ljava/util/LinkedHashMap;
.source "MonomythPartyMenu.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/LinkedHashMap<",
        "Landroid/graphics/Bitmap;",
        "Landroid/graphics/Bitmap;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;IFZ)V
    .locals 0

    .line 31
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu$2;->this$0:Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu;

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
            "Landroid/graphics/Bitmap;",
            "Landroid/graphics/Bitmap;",
            ">;)Z"
        }
    .end annotation

    .line 31
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/MonomythPartyMenu$2;->size()I

    move-result p1

    const/16 v0, 0x10

    if-le p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
