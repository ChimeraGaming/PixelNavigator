.class public final Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Value;
.super Ljava/lang/Object;
.source "DragonQuestVMaterials.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Value"
.end annotation


# instance fields
.field public final alpha:F

.field public final ambient:[F

.field public final blue:F

.field public final emission:[F

.field public final green:F

.field public final red:F

.field public final u:F

.field public final v:F


# direct methods
.method constructor <init>(FFF)V
    .locals 7

    .line 8
    const/high16 v5, 0x3f800000    # 1.0f

    const/high16 v6, 0x3f800000    # 1.0f

    const/high16 v4, 0x3f800000    # 1.0f

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Value;-><init>(FFFFFF)V

    return-void
.end method

.method constructor <init>(FFFFFF)V
    .locals 8

    .line 9
    const/4 v0, 0x3

    new-array v5, v0, [F

    const/4 v1, 0x0

    aput p4, v5, v1

    const/4 p4, 0x1

    aput p5, v5, p4

    const/4 p4, 0x2

    aput p6, v5, p4

    new-array v6, v0, [F

    fill-array-data v6, :array_0

    new-array v7, v0, [F

    move-object v1, p0

    move v2, p1

    move v3, p2

    move v4, p3

    invoke-direct/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Value;-><init>(FFF[F[F[F)V

    return-void

    nop

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method constructor <init>(FFF[F[F[F)V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Value;->alpha:F

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Value;->u:F

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Value;->v:F

    const/4 p1, 0x0

    aget p1, p4, p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Value;->red:F

    const/4 p1, 0x1

    aget p1, p4, p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Value;->green:F

    const/4 p1, 0x2

    aget p1, p4, p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Value;->blue:F

    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Value;->ambient:[F

    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Value;->emission:[F

    return-void
.end method
