.class public final Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Analysis;
.super Ljava/lang/Object;
.source "PoolRadianceAtlas.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Analysis"
.end annotation


# instance fields
.field public final boundary:[I

.field public final events:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Event;",
            ">;"
        }
    .end annotation
.end field

.field public final layout:I

.field public final region:I

.field public final world:Z


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;Ljava/util/List;[I)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Event;",
            ">;[I)V"
        }
    .end annotation

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->region:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Analysis;->region:I

    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->layout:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Analysis;->layout:I

    iget-boolean p1, p1, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceState$Snapshot;->world:Z

    iput-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Analysis;->world:Z

    invoke-static {p2}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Analysis;->events:Ljava/util/List;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/poolradiance/PoolRadianceAtlas$Analysis;->boundary:[I

    return-void
.end method
