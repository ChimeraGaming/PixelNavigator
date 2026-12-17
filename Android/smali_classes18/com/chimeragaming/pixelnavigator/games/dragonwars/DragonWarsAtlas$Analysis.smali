.class public final Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Analysis;
.super Ljava/lang/Object;
.source "DragonWarsAtlas.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Analysis"
.end annotation


# instance fields
.field public final area:I

.field public final cells:[B

.field public final events:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Event;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(I[BLjava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I[B",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Event;",
            ">;)V"
        }
    .end annotation

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Analysis;->area:I

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Analysis;->cells:[B

    invoke-static {p3}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonwars/DragonWarsAtlas$Analysis;->events:Ljava/util/List;

    return-void
.end method
