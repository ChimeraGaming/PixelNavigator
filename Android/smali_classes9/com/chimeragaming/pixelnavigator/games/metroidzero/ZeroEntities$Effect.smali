.class public final Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Effect;
.super Ljava/lang/Object;
.source "ZeroEntities.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;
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

.field public final stage:I

.field public final table:J

.field public final type:I

.field public final x:F

.field public final y:F


# direct methods
.method constructor <init>(FFJIZZIILjava/lang/String;)V
    .locals 0

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 90
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Effect;->x:F

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Effect;->y:F

    iput-wide p3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Effect;->table:J

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Effect;->frame:I

    iput-boolean p6, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Effect;->flipX:Z

    iput-boolean p7, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Effect;->flipY:Z

    iput p8, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Effect;->type:I

    iput p9, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Effect;->stage:I

    iput-object p10, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Effect;->name:Ljava/lang/String;

    .line 91
    return-void
.end method
