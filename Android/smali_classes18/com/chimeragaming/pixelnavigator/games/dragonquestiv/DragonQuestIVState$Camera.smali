.class public final Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Camera;
.super Ljava/lang/Object;
.source "DragonQuestIVState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Camera"
.end annotation


# instance fields
.field public final heading:I

.field public final projection:I

.field public final rotation:[F

.field public final translation:[F


# direct methods
.method constructor <init>(I[F)V
    .locals 1

    .line 240
    const/4 v0, 0x3

    new-array v0, v0, [F

    invoke-direct {p0, p1, p2, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Camera;-><init>(I[F[F)V

    return-void
.end method

.method constructor <init>(I[F[F)V
    .locals 1

    .line 241
    const/16 v0, 0x100

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Camera;-><init>(I[F[FI)V

    return-void
.end method

.method constructor <init>(I[F[FI)V
    .locals 0

    .line 242
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Camera;->heading:I

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Camera;->rotation:[F

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Camera;->translation:[F

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Camera;->projection:I

    return-void
.end method

.method static decode([B)Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Camera;
    .locals 9

    .line 244
    const/4 v0, 0x0

    if-eqz p0, :cond_9

    array-length v1, p0

    const/16 v2, 0xd0

    if-eq v1, v2, :cond_0

    goto/16 :goto_6

    .line 245
    :cond_0
    const/16 v1, 0x9

    new-array v2, v1, [F

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v1, :cond_1

    mul-int/lit8 v5, v4, 0x2

    add-int/lit16 v5, v5, 0xac

    invoke-static {p0, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->half([BI)I

    move-result v5

    int-to-short v5, v5

    int-to-float v5, v5

    const/high16 v6, 0x45800000    # 4096.0f

    div-float/2addr v5, v6

    aput v5, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 246
    :cond_1
    move v1, v3

    :goto_1
    const/4 v4, 0x3

    if-ge v1, v4, :cond_5

    const/4 v5, 0x0

    move v6, v3

    :goto_2
    if-ge v6, v4, :cond_2

    mul-int/lit8 v7, v1, 0x3

    add-int/2addr v7, v6

    aget v8, v2, v7

    aget v7, v2, v7

    mul-float/2addr v8, v7

    add-float/2addr v5, v8

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_2
    const v4, 0x3c23d70a    # 0.01f

    cmpg-float v4, v5, v4

    if-ltz v4, :cond_4

    const/high16 v4, 0x42800000    # 64.0f

    cmpl-float v4, v5, v4

    if-lez v4, :cond_3

    goto :goto_3

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_4
    :goto_3
    return-object v0

    .line 247
    :cond_5
    new-array v1, v4, [F

    :goto_4
    if-ge v3, v4, :cond_6

    mul-int/lit8 v5, v3, 0x4

    add-int/lit16 v5, v5, 0xc0

    invoke-static {p0, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->integer([BI)I

    move-result v5

    int-to-float v5, v5

    aput v5, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    .line 248
    :cond_6
    const/16 v3, 0x70

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->integer([BI)I

    move-result v3

    const/4 v4, 0x1

    if-lt v3, v4, :cond_8

    const v4, 0xffff

    if-le v3, v4, :cond_7

    goto :goto_5

    :cond_7
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Camera;

    const/16 v4, 0x7e

    invoke-static {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->half([BI)I

    move-result p0

    and-int/lit16 p0, p0, 0xfff

    invoke-direct {v0, p0, v2, v1, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Camera;-><init>(I[F[FI)V

    :cond_8
    :goto_5
    return-object v0

    .line 244
    :cond_9
    :goto_6
    return-object v0
.end method
