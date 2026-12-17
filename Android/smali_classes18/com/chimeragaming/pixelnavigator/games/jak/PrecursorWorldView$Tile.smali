.class final Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;
.super Ljava/lang/Object;
.source "PrecursorWorldView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Tile"
.end annotation


# instance fields
.field decoded:Z

.field final entry:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;

.field final label:Landroid/graphics/RectF;

.field thumbnail:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;)V
    .locals 1

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 75
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;->label:Landroid/graphics/RectF;

    .line 80
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Tile;->entry:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Entry;

    .line 81
    return-void
.end method
