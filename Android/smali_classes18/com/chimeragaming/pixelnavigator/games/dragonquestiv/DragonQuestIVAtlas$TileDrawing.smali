.class final Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$TileDrawing;
.super Ljava/lang/Object;
.source "DragonQuestIVAtlas.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "TileDrawing"
.end annotation


# instance fields
.field final area:Landroid/graphics/RectF;

.field final image:Landroid/graphics/Bitmap;


# direct methods
.method constructor <init>(Landroid/graphics/Bitmap;Landroid/graphics/RectF;)V
    .locals 0

    .line 120
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$TileDrawing;->image:Landroid/graphics/Bitmap;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$TileDrawing;->area:Landroid/graphics/RectF;

    return-void
.end method
