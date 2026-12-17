.class Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$1;
.super Ljava/util/LinkedHashMap;
.source "FinalFantasyIVAtlas.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/LinkedHashMap<",
        "Ljava/lang/Integer;",
        "Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$Sheets;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;IFZ)V
    .locals 0

    .line 35
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas;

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
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$Sheets;",
            ">;)Z"
        }
    .end annotation

    .line 36
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyiv/FinalFantasyIVAtlas$1;->size()I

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
