.class final Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;
.super Ljava/lang/Object;
.source "Bof2GbaStaticAtlas.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Tile"
.end annotation


# instance fields
.field final height:I

.field final indexPath:Ljava/lang/String;

.field final path:Ljava/lang/String;

.field final width:I

.field final x:I

.field final y:I


# direct methods
.method constructor <init>(Ljava/lang/String;IIIILjava/lang/String;)V
    .locals 0

    .line 408
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 409
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;->path:Ljava/lang/String;

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;->x:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;->y:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;->width:I

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;->height:I

    .line 410
    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Tile;->indexPath:Ljava/lang/String;

    .line 411
    return-void
.end method
