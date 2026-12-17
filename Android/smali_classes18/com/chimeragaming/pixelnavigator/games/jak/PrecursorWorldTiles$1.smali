.class Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$1;
.super Landroid/util/LruCache;
.source "PrecursorWorldTiles.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;-><init>(Landroid/content/Context;Ljava/lang/Runnable;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$Loader;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/util/LruCache<",
        "Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$Key;",
        "Landroid/graphics/Bitmap;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;I)V
    .locals 0

    .line 74
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$1;->this$0:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles;

    invoke-direct {p0, p2}, Landroid/util/LruCache;-><init>(I)V

    return-void
.end method


# virtual methods
.method protected sizeOf(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$Key;Landroid/graphics/Bitmap;)I
    .locals 0

    .line 76
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getAllocationByteCount()I

    move-result p1

    return p1
.end method

.method protected bridge synthetic sizeOf(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0

    .line 74
    check-cast p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$Key;

    check-cast p2, Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$1;->sizeOf(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldTiles$Key;Landroid/graphics/Bitmap;)I

    move-result p1

    return p1
.end method
