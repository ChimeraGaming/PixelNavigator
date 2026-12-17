.class final Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$Key;
.super Ljava/lang/Object;
.source "PrecursorWorldTiles.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Key"
.end annotation


# instance fields
.field final id:Ljava/lang/String;

.field final sample:I


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$Key;->id:Ljava/lang/String;

    .line 44
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$Key;->sample:I

    .line 45
    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 3

    .line 48
    instance-of v0, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$Key;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 49
    :cond_0
    check-cast p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$Key;

    .line 50
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$Key;->sample:I

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$Key;->sample:I

    if-ne v0, v2, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$Key;->id:Ljava/lang/String;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$Key;->id:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method public hashCode()I
    .locals 2

    .line 54
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$Key;->id:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$Key;->sample:I

    add-int/2addr v0, v1

    return v0
.end method
