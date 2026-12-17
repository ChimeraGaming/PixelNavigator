.class final Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Drawing;
.super Ljava/lang/Object;
.source "DragonQuestIVAtlas.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Drawing"
.end annotation


# instance fields
.field final area:Landroid/graphics/RectF;

.field final depth:F

.field final image:Landroid/graphics/Bitmap;

.field final source:Landroid/graphics/Rect;


# direct methods
.method constructor <init>(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;F)V
    .locals 0

    .line 129
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Drawing;->image:Landroid/graphics/Bitmap;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Drawing;->source:Landroid/graphics/Rect;

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Drawing;->area:Landroid/graphics/RectF;

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVAtlas$Drawing;->depth:F

    return-void
.end method
