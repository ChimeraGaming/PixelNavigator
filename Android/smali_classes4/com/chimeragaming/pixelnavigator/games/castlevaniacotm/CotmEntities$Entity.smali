.class public final Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities$Entity;
.super Ljava/lang/Object;
.source "CotmEntities.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Entity"
.end annotation


# instance fields
.field public final candle:Z

.field public final enemy:Z

.field public final flipX:Z

.field public final flipY:Z

.field public final hp:I

.field public final id:I

.field public final placement:J

.field public final type:I

.field public final variant:I

.field public final x:F

.field public final y:F


# direct methods
.method constructor <init>(IIIIZZFFJZZ)V
    .locals 0

    .line 128
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 129
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities$Entity;->type:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities$Entity;->id:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities$Entity;->hp:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities$Entity;->variant:I

    iput-boolean p5, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities$Entity;->enemy:Z

    iput-boolean p6, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities$Entity;->candle:Z

    .line 130
    iput p7, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities$Entity;->x:F

    iput p8, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities$Entity;->y:F

    iput-wide p9, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities$Entity;->placement:J

    iput-boolean p11, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities$Entity;->flipX:Z

    iput-boolean p12, p0, Lcom/chimeragaming/pixelnavigator/games/castlevaniacotm/CotmEntities$Entity;->flipY:Z

    .line 131
    return-void
.end method
