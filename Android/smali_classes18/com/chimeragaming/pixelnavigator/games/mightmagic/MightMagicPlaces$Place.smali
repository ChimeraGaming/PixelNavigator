.class public final Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;
.super Ljava/lang/Object;
.source "MightMagicPlaces.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Place"
.end annotation


# instance fields
.field public final code:Ljava/lang/String;

.field public final facing:I

.field public final level:I

.field public final mode:I

.field public final name:Ljava/lang/String;

.field public final x:I

.field public final y:I


# direct methods
.method constructor <init>(IIIIILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;->level:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;->x:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;->y:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;->facing:I

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;->mode:I

    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;->name:Ljava/lang/String;

    iput-object p7, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;->code:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public available(Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;)Z
    .locals 2

    .line 8
    iget v0, p1, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->level:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;->level:I

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;->x:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicPlaces$Place;->y:I

    invoke-virtual {p1, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/mightmagic/MightMagicState$Snapshot;->eventAvailable(II)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
