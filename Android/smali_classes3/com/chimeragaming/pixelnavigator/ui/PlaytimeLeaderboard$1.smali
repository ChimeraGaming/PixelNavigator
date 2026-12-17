.class Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$1;
.super Ljava/lang/Object;
.source "PlaytimeLeaderboard.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard;->entries(Landroid/app/Activity;)Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$Entry;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$Entry;Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$Entry;)I
    .locals 2

    .line 64
    iget-wide v0, p2, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$Entry;->time:J

    iget-wide p1, p1, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$Entry;->time:J

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Long;->compare(JJ)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 62
    check-cast p1, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$Entry;

    check-cast p2, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$Entry;

    invoke-virtual {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$1;->compare(Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$Entry;Lcom/chimeragaming/pixelnavigator/ui/PlaytimeLeaderboard$Entry;)I

    move-result p1

    return p1
.end method
