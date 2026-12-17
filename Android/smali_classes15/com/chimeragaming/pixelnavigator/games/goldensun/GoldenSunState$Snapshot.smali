.class public final Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;
.super Ljava/lang/Object;
.source "GoldenSunState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;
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
            "Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;",
            ">;"
        }
    .end annotation
.end field

.field public final io:[B

.field public final items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;",
            ">;"
        }
    .end annotation
.end field

.field public final map:I

.field public final oam:[B

.field public final objVram:[B

.field public final palette:[B

.field public final player:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;

.field public final shadow:[B

.field public final terrain:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;


# direct methods
.method constructor <init>(ILcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;Ljava/util/List;[BLcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;[B[B[BLjava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;",
            ">;[B",
            "Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;",
            "[B[B[B",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunItems$Marker;",
            ">;)V"
        }
    .end annotation

    .line 203
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->map:I

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->player:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->actors:Ljava/util/List;

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->palette:[B

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->terrain:Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Terrain;

    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->objVram:[B

    iput-object p7, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->oam:[B

    if-nez p6, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x80

    invoke-static {p6, p1}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p1

    :goto_0
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->shadow:[B

    iput-object p8, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->io:[B

    iput-object p9, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Snapshot;->items:Ljava/util/List;

    return-void
.end method
