.class public final Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Effect;
.super Ljava/lang/Object;
.source "FusionEntities.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Effect"
.end annotation


# instance fields
.field public final flipX:Z

.field public final flipY:Z

.field public final frame:I

.field public final name:Ljava/lang/String;

.field public final palette:I

.field public final stage:I

.field public final table:J

.field public final type:I

.field public final x:F

.field public final y:F


# direct methods
.method constructor <init>(FFJIIZZIILjava/lang/String;)V
    .locals 0

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 82
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Effect;->x:F

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Effect;->y:F

    iput-wide p3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Effect;->table:J

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Effect;->frame:I

    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Effect;->palette:I

    iput-boolean p7, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Effect;->flipX:Z

    iput-boolean p8, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Effect;->flipY:Z

    iput p9, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Effect;->type:I

    iput p10, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Effect;->stage:I

    iput-object p11, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Effect;->name:Ljava/lang/String;

    .line 83
    return-void
.end method
