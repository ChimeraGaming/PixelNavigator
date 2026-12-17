.class final Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;
.super Ljava/lang/Object;
.source "TreJohtoMapAtlas.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "VisitedActor"
.end annotation


# instance fields
.field final bitmap:Landroid/graphics/Bitmap;

.field final flag:I

.field final frameKey:I

.field final graphicsId:I

.field final stableSince:J

.field final x:I

.field final y:I


# direct methods
.method constructor <init>(Landroid/graphics/Bitmap;IIIIIJ)V
    .locals 0

    .line 179
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 180
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;->bitmap:Landroid/graphics/Bitmap;

    .line 181
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;->x:I

    .line 182
    iput p3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;->y:I

    .line 183
    iput p4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;->flag:I

    .line 184
    iput p5, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;->graphicsId:I

    .line 185
    iput p6, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;->frameKey:I

    .line 186
    iput-wide p7, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$VisitedActor;->stableSince:J

    .line 187
    return-void
.end method
