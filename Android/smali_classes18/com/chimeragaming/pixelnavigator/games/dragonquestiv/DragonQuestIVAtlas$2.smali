.class Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$2;
.super Ljava/util/LinkedHashMap;
.source "DragonQuestIVAtlas.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/LinkedHashMap<",
        "Ljava/lang/String;",
        "Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Sprite;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;IFZ)V
    .locals 0

    .line 35
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$2;->this$0:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;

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
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Sprite;",
            ">;)Z"
        }
    .end annotation

    .line 36
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$2;->size()I

    move-result p1

    const/16 v0, 0x80

    if-le p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
