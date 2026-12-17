.class Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$1;
.super Ljava/util/LinkedHashMap;
.source "ZeroSprites.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/LinkedHashMap<",
        "Ljava/lang/String;",
        "Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Cached;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites;IFZ)V
    .locals 0

    .line 14
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites;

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
            "Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Cached;",
            ">;)Z"
        }
    .end annotation

    .line 15
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$1;->size()I

    move-result p1

    const/16 v0, 0x100

    if-le p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
