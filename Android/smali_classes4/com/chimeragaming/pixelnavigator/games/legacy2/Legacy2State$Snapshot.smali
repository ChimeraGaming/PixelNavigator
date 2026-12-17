.class public final Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;
.super Ljava/lang/Object;
.source "Legacy2State.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Snapshot"
.end annotation


# instance fields
.field public final actors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;",
            ">;"
        }
    .end annotation
.end field

.field public final map:J

.field public final player:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;

.field public final world:Z


# direct methods
.method constructor <init>(JLcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J",
            "Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;",
            ">;)V"
        }
    .end annotation

    .line 234
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;->map:J

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;->player:Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Actor;

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;->actors:Ljava/util/List;

    const-wide/32 p3, 0x85c0814

    cmp-long p1, p1, p3

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/legacy2/Legacy2State$Snapshot;->world:Z

    return-void
.end method
