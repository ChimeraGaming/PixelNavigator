.class public final Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Actor;
.super Ljava/lang/Object;
.source "FusionEntities.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Actor"
.end annotation


# instance fields
.field public final frame:I

.field public final gfxSlot:I

.field public final hp:I

.field public final id:I

.field public final paletteRow:I

.field public final properties:I

.field public final rotation:I

.field public final scaling:I

.field public final slot:I

.field public final spritesetProperties:I

.field public final status:I

.field public final table:J

.field public final x:F

.field public final y:F


# direct methods
.method constructor <init>(IFFIIIIIJIIIII)V
    .locals 0

    .line 96
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 97
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Actor;->slot:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Actor;->x:F

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Actor;->y:F

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Actor;->status:I

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Actor;->properties:I

    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Actor;->id:I

    iput p7, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Actor;->hp:I

    iput p8, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Actor;->frame:I

    iput-wide p9, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Actor;->table:J

    .line 98
    iput p11, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Actor;->gfxSlot:I

    iput p12, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Actor;->paletteRow:I

    iput p13, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Actor;->spritesetProperties:I

    iput p14, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Actor;->scaling:I

    iput p15, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Actor;->rotation:I

    .line 99
    return-void
.end method
