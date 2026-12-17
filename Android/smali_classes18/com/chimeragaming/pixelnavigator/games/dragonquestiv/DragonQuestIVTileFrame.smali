.class public final Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;
.super Ljava/lang/Object;
.source "DragonQuestIVTileFrame.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame$Quad;
    }
.end annotation


# instance fields
.field public final bottom:I

.field public final definitionCount:I

.field public final definitions:J

.field public final flags:I

.field public final foreground:I

.field public final grid:J

.field public final height:I

.field public final instance:I

.field public final left:I

.field public final matrix:[F

.field public final right:I

.field public final size:I

.field public final top:I

.field public final width:I

.field public final x:I

.field public final z:I


# direct methods
.method private constructor <init>([BI)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    add-int/lit16 v0, p2, 0x80

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->half([BI)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->definitionCount:I

    add-int/lit16 v0, p2, 0x84

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->integer([BI)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->flags:I

    add-int/lit16 v0, p2, 0x82

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->half([BI)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->instance:I

    add-int/lit8 v0, p2, 0x60

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->half([BI)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->width:I

    add-int/lit8 v0, p2, 0x62

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->half([BI)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->height:I

    add-int/lit8 v0, p2, 0x7c

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->half([BI)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->size:I

    add-int/lit8 v0, p2, 0x7e

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->half([BI)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->foreground:I

    .line 9
    add-int/lit8 v0, p2, 0x64

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->integer([BI)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->left:I

    add-int/lit8 v0, p2, 0x68

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->integer([BI)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->top:I

    add-int/lit8 v0, p2, 0x6c

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->integer([BI)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->right:I

    add-int/lit8 v0, p2, 0x70

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->integer([BI)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->bottom:I

    add-int/lit8 v0, p2, 0x58

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->word([BI)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->definitions:J

    add-int/lit8 v0, p2, 0x5c

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->word([BI)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->grid:J

    add-int/lit8 v0, p2, 0x48

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->integer([BI)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->x:I

    add-int/lit8 v0, p2, 0x50

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->integer([BI)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->z:I

    .line 10
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->definitionCount:I

    const/4 v1, 0x1

    if-lt v0, v1, :cond_3

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->definitionCount:I

    const v2, 0xffff

    if-gt v0, v2, :cond_3

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->width:I

    if-lt v0, v1, :cond_3

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->width:I

    const/16 v2, 0x400

    if-gt v0, v2, :cond_3

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->height:I

    if-lt v0, v1, :cond_3

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->height:I

    if-gt v0, v2, :cond_3

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->size:I

    if-lt v0, v1, :cond_3

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->size:I

    const/16 v2, 0x7fff

    if-gt v0, v2, :cond_3

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->foreground:I

    if-gt v0, v1, :cond_3

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->definitions:J

    const/16 v2, 0x8

    invoke-static {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->pointer(JI)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->grid:J

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->width:I

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->height:I

    mul-int/2addr v2, v3

    mul-int/lit8 v2, v2, 0x2

    invoke-static {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->halfPointer(JI)Z

    move-result v0

    if-eqz v0, :cond_3

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->left:I

    int-to-long v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(J)J

    move-result-wide v0

    const-wide/32 v2, 0x10000

    cmp-long v0, v0, v2

    if-gtz v0, :cond_3

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->top:I

    int-to-long v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(J)J

    move-result-wide v0

    cmp-long v0, v0, v2

    if-gtz v0, :cond_3

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->right:I

    int-to-long v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(J)J

    move-result-wide v0

    cmp-long v0, v0, v2

    if-gtz v0, :cond_3

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->bottom:I

    int-to-long v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(J)J

    move-result-wide v0

    cmp-long v0, v0, v2

    if-gtz v0, :cond_3

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->right:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->left:I

    if-lt v0, v1, :cond_3

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->bottom:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->top:I

    if-lt v0, v1, :cond_3

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->right:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->left:I

    sub-int/2addr v0, v1

    int-to-long v0, v0

    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->bottom:I

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->top:I

    sub-int/2addr v4, v5

    int-to-long v4, v4

    mul-long/2addr v0, v4

    cmp-long v0, v0, v2

    if-gtz v0, :cond_3

    .line 11
    const/16 v0, 0xc

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->matrix:[F

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/16 v2, 0x9

    if-ge v1, v2, :cond_0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->matrix:[F

    mul-int/lit8 v3, v1, 0x2

    add-int/2addr v3, p2

    invoke-static {p1, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->half([BI)I

    move-result v3

    int-to-short v3, v3

    int-to-float v3, v3

    const/high16 v4, 0x45800000    # 4096.0f

    div-float/2addr v3, v4

    aput v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    :goto_1
    const/4 v1, 0x3

    if-ge v0, v1, :cond_2

    add-int/lit8 v1, p2, 0x14

    mul-int/lit8 v2, v0, 0x4

    add-int/2addr v1, v2

    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->integer([BI)I

    move-result v1

    int-to-long v2, v1

    invoke-static {v2, v3}, Ljava/lang/Math;->abs(J)J

    move-result-wide v2

    const-wide/32 v4, 0x989680

    cmp-long v2, v2, v4

    if-gtz v2, :cond_1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->matrix:[F

    add-int/lit8 v3, v0, 0x9

    int-to-float v1, v1

    aput v1, v2, v3

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Native tile matrix"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 12
    :cond_2
    return-void

    .line 10
    :cond_3
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Native tile bounds"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static decode([BI)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([BI)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 14
    if-ltz p1, :cond_4

    const/16 v0, 0x800

    if-gt p1, v0, :cond_4

    if-eqz p0, :cond_4

    array-length v0, p0

    mul-int/lit16 v1, p1, 0x94

    if-ne v0, v1, :cond_4

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_3

    mul-int/lit16 v2, v1, 0x94

    add-int/lit16 v3, v2, 0x90

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->integer([BI)I

    move-result v3

    if-eqz v3, :cond_2

    add-int/lit16 v3, v2, 0x84

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->integer([BI)I

    move-result v3

    and-int/lit8 v3, v3, 0x1

    if-nez v3, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v3, v2, 0x22

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->half([BI)I

    move-result v3

    const/4 v4, 0x2

    if-ne v3, v4, :cond_1

    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;

    invoke-direct {v3, p0, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;-><init>([BI)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Native tile object identity"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_4
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Native tile pool"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public maskX()I
    .locals 1

    .line 16
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->flags:I

    and-int/lit8 v0, v0, 0x40

    if-eqz v0, :cond_0

    const/4 v0, -0x1

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->width:I

    rem-int/lit8 v0, v0, 0x2

    if-nez v0, :cond_1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->width:I

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_1
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->width:I

    :goto_0
    return v0
.end method

.method public maskY()I
    .locals 1

    .line 16
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->flags:I

    and-int/lit16 v0, v0, 0x80

    if-eqz v0, :cond_0

    const/4 v0, -0x1

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->height:I

    rem-int/lit8 v0, v0, 0x2

    if-nez v0, :cond_1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->height:I

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_1
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->height:I

    :goto_0
    return v0
.end method

.method public project(III)[F
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 24
    const/4 v0, 0x1

    if-lt p3, v0, :cond_1

    const v1, 0xffff

    if-gt p3, v1, :cond_1

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->width:I

    const/4 v2, 0x2

    div-int/2addr v1, v2

    sub-int/2addr p1, v1

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->size:I

    mul-int/2addr p1, v1

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->height:I

    div-int/2addr v1, v2

    sub-int/2addr p2, v1

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->size:I

    mul-int/2addr p2, v1

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->matrix:[F

    const/4 v3, 0x0

    aget v1, v1, v3

    int-to-float p1, p1

    mul-float/2addr v1, p1

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->matrix:[F

    aget v4, v4, v2

    int-to-float p2, p2

    mul-float/2addr v4, p2

    add-float/2addr v1, v4

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->matrix:[F

    const/16 v5, 0x9

    aget v4, v4, v5

    add-float/2addr v1, v4

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->matrix:[F

    const/4 v5, 0x3

    aget v4, v4, v5

    mul-float/2addr v4, p1

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->matrix:[F

    const/4 v6, 0x5

    aget v5, v5, v6

    mul-float/2addr v5, p2

    add-float/2addr v4, v5

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->matrix:[F

    const/16 v6, 0xa

    aget v5, v5, v6

    add-float/2addr v4, v5

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->matrix:[F

    const/4 v6, 0x6

    aget v5, v5, v6

    mul-float/2addr v5, p1

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->matrix:[F

    const/16 v6, 0x8

    aget p1, p1, v6

    mul-float/2addr p1, p2

    add-float/2addr v5, p1

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->matrix:[F

    const/16 p2, 0xb

    aget p1, p1, p2

    add-float/2addr v5, p1

    const/4 p1, 0x0

    cmpg-float p1, v5, p1

    if-lez p1, :cond_0

    int-to-float p1, p3

    mul-float/2addr v1, p1

    div-float/2addr v1, v5

    const/high16 p2, 0x43000000    # 128.0f

    add-float/2addr v1, p2

    mul-float/2addr p1, v4

    div-float/2addr p1, v5

    const/high16 p2, 0x42e00000    # 112.0f

    add-float/2addr p1, p2

    new-array p2, v2, [F

    aput v1, p2, v3

    aput p1, p2, v0

    return-object p2

    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Native tile plane behind camera"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Native tile projection"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public quads(II)Ljava/util/List;
    .locals 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame$Quad;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 19
    move-object/from16 v0, p0

    move/from16 v1, p1

    const/4 v2, 0x1

    if-lt v1, v2, :cond_9

    const/16 v3, 0x100

    if-gt v1, v3, :cond_9

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->maskX()I

    move-result v4

    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->maskY()I

    move-result v5

    .line 20
    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->flags:I

    const/16 v7, 0x8

    and-int/2addr v6, v7

    if-eqz v6, :cond_4

    add-int/lit16 v6, v1, 0xff

    div-int/2addr v6, v1

    const/4 v10, 0x2

    add-int/2addr v6, v10

    iget v11, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->x:I

    div-int/2addr v11, v1

    sub-int/2addr v11, v2

    iget v12, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->z:I

    div-int/2addr v12, v1

    sub-int/2addr v12, v2

    const/4 v13, 0x0

    :goto_0
    if-ge v13, v6, :cond_8

    iget v14, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->height:I

    add-int v15, v12, v13

    add-int/2addr v15, v2

    sub-int/2addr v14, v15

    and-int/2addr v14, v5

    if-ltz v14, :cond_3

    iget v15, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->height:I

    if-lt v14, v15, :cond_0

    move/from16 v20, v6

    move/from16 v21, v10

    goto :goto_3

    :cond_0
    iget v15, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->z:I

    rem-int/2addr v15, v1

    neg-int v15, v15

    sub-int/2addr v15, v1

    mul-int v16, v13, v1

    add-int v15, v15, v16

    int-to-float v15, v15

    const/4 v8, 0x0

    :goto_1
    if-ge v8, v6, :cond_3

    add-int v17, v11, v8

    and-int v10, v17, v4

    if-ltz v10, :cond_2

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->width:I

    if-lt v10, v2, :cond_1

    move/from16 v20, v6

    const/16 v21, 0x2

    goto :goto_2

    :cond_1
    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->x:I

    rem-int/2addr v2, v1

    neg-int v2, v2

    sub-int/2addr v2, v1

    mul-int v18, v8, v1

    add-int v2, v2, v18

    int-to-float v2, v2

    new-instance v9, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame$Quad;

    int-to-float v7, v1

    add-float v19, v2, v7

    add-float/2addr v7, v15

    move/from16 v20, v6

    const/16 v1, 0x8

    new-array v6, v1, [F

    const/4 v1, 0x0

    aput v2, v6, v1

    const/4 v1, 0x1

    aput v15, v6, v1

    const/16 v21, 0x2

    aput v19, v6, v21

    const/16 v17, 0x3

    aput v15, v6, v17

    const/16 v16, 0x4

    aput v2, v6, v16

    const/4 v2, 0x5

    aput v7, v6, v2

    const/4 v2, 0x6

    aput v19, v6, v2

    const/4 v2, 0x7

    aput v7, v6, v2

    invoke-direct {v9, v10, v14, v1, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame$Quad;-><init>(IIZ[F)V

    invoke-interface {v3, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_2
    move/from16 v20, v6

    const/16 v21, 0x2

    :goto_2
    add-int/lit8 v8, v8, 0x1

    move/from16 v1, p1

    move/from16 v6, v20

    move/from16 v10, v21

    const/4 v2, 0x1

    const/16 v7, 0x8

    goto :goto_1

    :cond_3
    move/from16 v20, v6

    move/from16 v21, v10

    :goto_3
    add-int/lit8 v13, v13, 0x1

    move/from16 v1, p1

    move/from16 v6, v20

    move/from16 v10, v21

    const/4 v2, 0x1

    const/16 v7, 0x8

    goto/16 :goto_0

    .line 21
    :cond_4
    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->top:I

    :goto_4
    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->bottom:I

    if-ge v1, v2, :cond_8

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->left:I

    :goto_5
    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->right:I

    if-ge v2, v6, :cond_7

    and-int v6, v2, v4

    and-int v7, v1, v5

    if-ltz v6, :cond_6

    iget v8, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->width:I

    if-ge v6, v8, :cond_6

    if-ltz v7, :cond_6

    iget v8, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->height:I

    if-ge v7, v8, :cond_6

    const/16 v8, 0x8

    new-array v9, v8, [F

    const/4 v10, 0x0

    :goto_6
    const/4 v11, 0x4

    if-ge v10, v11, :cond_5

    and-int/lit8 v12, v10, 0x1

    add-int/2addr v12, v2

    shr-int/lit8 v13, v10, 0x1

    add-int/2addr v13, v1

    move/from16 v14, p2

    invoke-virtual {v0, v12, v13, v14}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->project(III)[F

    move-result-object v12

    mul-int/lit8 v13, v10, 0x2

    const/4 v15, 0x0

    aget v16, v12, v15

    aput v16, v9, v13

    const/16 v16, 0x1

    add-int/lit8 v13, v13, 0x1

    aget v12, v12, v16

    aput v12, v9, v13

    add-int/lit8 v10, v10, 0x1

    goto :goto_6

    :cond_5
    move/from16 v14, p2

    const/4 v15, 0x0

    const/16 v16, 0x1

    new-instance v10, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame$Quad;

    invoke-direct {v10, v6, v7, v15, v9}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame$Quad;-><init>(IIZ[F)V

    invoke-interface {v3, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_6
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Native tile wrapped cell"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_7
    move/from16 v14, p2

    const/16 v8, 0x8

    const/4 v11, 0x4

    const/4 v15, 0x0

    const/16 v16, 0x1

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_8
    invoke-static {v3}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    return-object v1

    .line 19
    :cond_9
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Native tile pixel size"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
.end method
