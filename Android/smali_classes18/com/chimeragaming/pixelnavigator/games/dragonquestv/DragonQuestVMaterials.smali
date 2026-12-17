.class public final Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;
.super Ljava/lang/Object;
.source "DragonQuestVMaterials.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Layout;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Surface;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Result;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Value;
    }
.end annotation


# instance fields
.field final layouts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Layout;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;->layouts:Ljava/util/List;

    return-void
.end method

.method public static alpha([B[BF[B[B)F
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 29
    const/high16 v0, 0x3f800000    # 1.0f

    sub-float p2, v0, p2

    const/16 v1, 0x2a

    aget-byte v1, p1, v1

    const/16 v2, 0xff

    and-int/2addr v1, v2

    const/4 v3, 0x4

    if-eq v1, v2, :cond_0

    mul-int/2addr v1, v3

    invoke-static {p3, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;->number([BI)F

    move-result p3

    sub-float/2addr v0, p3

    mul-float/2addr p2, v0

    :cond_0
    const/16 p3, 0x1c

    invoke-static {p0, p3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;->number([BI)F

    move-result v0

    mul-float/2addr p2, v0

    const/16 v0, 0x20

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;->number([BI)F

    move-result p0

    mul-float/2addr p2, p0

    const/16 p0, 0x4c

    invoke-static {p1, p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;->number([BI)F

    move-result p0

    const/16 v0, 0x2c

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;->word([BI)I

    move-result p1

    .line 30
    const/4 v0, -0x1

    if-eq p1, v0, :cond_4

    if-ltz p1, :cond_3

    if-ge p1, v3, :cond_3

    mul-int/lit8 p1, p1, 0x60

    invoke-static {p4, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;->word([BI)I

    move-result v0

    add-int/2addr p1, p3

    invoke-static {p4, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;->number([BI)F

    move-result p1

    if-nez v0, :cond_1

    add-float/2addr p0, p1

    goto :goto_0

    :cond_1
    const/4 p3, 0x1

    if-ne v0, p3, :cond_2

    mul-float/2addr p0, p1

    goto :goto_0

    :cond_2
    const/4 p3, 0x2

    if-ne v0, p3, :cond_4

    move p0, p1

    goto :goto_0

    :cond_3
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Native color channel"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 31
    :cond_4
    :goto_0
    mul-float/2addr p2, p0

    invoke-static {p2}, Ljava/lang/Float;->isFinite(F)Z

    move-result p0

    if-eqz p0, :cond_5

    return p2

    :cond_5
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Native material alpha"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static color([B[BII)[F
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 37
    const/4 v0, 0x3

    new-array v1, v0, [F

    invoke-static {p0, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;->number([BI)F

    move-result v2

    const/4 v3, 0x0

    aput v2, v1, v3

    add-int/lit8 v2, p2, 0x4

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;->number([BI)F

    move-result v2

    const/4 v4, 0x1

    aput v2, v1, v4

    add-int/lit8 p2, p2, 0x8

    invoke-static {p0, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;->number([BI)F

    move-result p2

    const/4 v2, 0x2

    aput p2, v1, v2

    const/16 p2, 0x2c

    invoke-static {p0, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;->word([BI)I

    move-result p0

    const/4 p2, -0x1

    if-eq p0, p2, :cond_4

    if-ltz p0, :cond_3

    const/4 p2, 0x4

    if-ge p0, p2, :cond_3

    mul-int/lit8 p0, p0, 0x60

    add-int/2addr p0, p3

    invoke-static {p1, p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;->word([BI)I

    move-result p2

    :goto_0
    if-ge v3, v0, :cond_4

    add-int/lit8 p3, p0, 0x10

    mul-int/lit8 v5, v3, 0x4

    add-int/2addr p3, v5

    invoke-static {p1, p3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;->number([BI)F

    move-result p3

    if-nez p2, :cond_0

    aget v5, v1, v3

    add-float/2addr v5, p3

    aput v5, v1, v3

    goto :goto_1

    :cond_0
    if-ne p2, v4, :cond_1

    aget v5, v1, v3

    mul-float/2addr v5, p3

    aput v5, v1, v3

    goto :goto_1

    :cond_1
    if-ne p2, v2, :cond_2

    aput p3, v1, v3

    :cond_2
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Native color channel"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4
    return-object v1
.end method

.method public static diffuse([B[B)[F
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 34
    const/16 v0, 0x40

    const/4 v1, 0x0

    invoke-static {p0, p1, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;->color([B[BII)[F

    move-result-object p0

    return-object p0
.end method

.method static half([BI)I
    .locals 1

    .line 17
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method static number([BI)F
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 18
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;->word([BI)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->isFinite(F)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const v0, 0x49742400    # 1000000.0f

    cmpl-float p1, p1, v0

    if-gtz p1, :cond_0

    return p0

    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Native material value"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static uv([BI)[F
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 40
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;->word([BI)I

    move-result v0

    const/4 v1, 0x2

    if-nez v0, :cond_0

    new-array p0, v1, [F

    return-object p0

    :cond_0
    add-int/lit8 v0, p1, 0x38

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;->half([BI)I

    move-result v0

    add-int/lit8 v2, p1, 0x3a

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;->half([BI)I

    move-result v2

    if-lez v0, :cond_1

    if-ge v2, v0, :cond_1

    int-to-float v2, v2

    int-to-float v0, v0

    div-float/2addr v2, v0

    goto :goto_0

    :cond_1
    const/high16 v2, 0x3f800000    # 1.0f

    :goto_0
    add-int/lit8 v0, p1, 0x2c

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;->number([BI)F

    move-result v0

    add-int/lit8 v3, p1, 0x30

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;->number([BI)F

    move-result v3

    add-int/lit8 v4, p1, 0x8

    invoke-static {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;->word([BI)I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x39800000

    mul-float/2addr v4, v5

    sub-float/2addr v4, v0

    mul-float/2addr v4, v2

    add-float/2addr v4, v0

    add-int/lit8 p1, p1, 0x1c

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;->word([BI)I

    move-result p0

    int-to-float p0, p0

    mul-float/2addr p0, v5

    sub-float/2addr p0, v3

    mul-float/2addr p0, v2

    add-float/2addr p0, v3

    new-array p1, v1, [F

    const/4 v0, 0x0

    aput v4, p1, v0

    const/4 v0, 0x1

    aput p0, p1, v0

    return-object p1
.end method

.method static word([BI)I
    .locals 0

    .line 16
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->word([BI)I

    move-result p0

    return p0
.end method


# virtual methods
.method discover(ILcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Discovery;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 20
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Layout;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Layout;-><init>()V

    iput p1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Layout;->owner:I

    add-int/lit8 v1, p1, 0x14

    const/4 v2, 0x4

    invoke-virtual {p2, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Discovery;->read(II)[B

    move-result-object v1

    const/4 v3, 0x0

    invoke-static {v1, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;->word([BI)I

    move-result v1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Layout;->first:I

    add-int/lit16 v1, p1, 0x1e8

    invoke-virtual {p2, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Discovery;->read(II)[B

    move-result-object v1

    invoke-static {v1, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;->word([BI)I

    move-result v1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Layout;->groupSource:I

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Layout;->groupSource:I

    const/16 v4, 0x70

    if-nez v1, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Layout;->groupSource:I

    add-int/2addr v1, v4

    invoke-virtual {p2, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Discovery;->read(II)[B

    move-result-object v1

    invoke-static {v1, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;->word([BI)I

    move-result v1

    :goto_0
    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Layout;->groupId:I

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Layout;->groupId:I

    if-ltz v1, :cond_8

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Layout;->groupId:I

    const/16 v5, 0x40

    if-ge v1, v5, :cond_8

    .line 21
    add-int/lit16 p1, p1, 0x1a8

    const/16 v1, 0x8

    invoke-virtual {p2, p1, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Discovery;->read(II)[B

    move-result-object p1

    invoke-static {p1, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;->word([BI)I

    move-result v1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Layout;->uvPointer:I

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;->word([BI)I

    move-result p1

    iput p1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Layout;->uvCount:I

    iget p1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Layout;->uvCount:I

    if-ltz p1, :cond_7

    iget p1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Layout;->uvCount:I

    const/16 v1, 0x1000

    if-gt p1, v1, :cond_7

    iget p1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Layout;->uvCount:I

    if-lez p1, :cond_1

    iget p1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Layout;->uvPointer:I

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Layout;->uvCount:I

    mul-int/2addr v2, v5

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->address(II)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 22
    :cond_1
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Layout;->first:I

    :goto_1
    if-eqz v2, :cond_6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {p1, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result v3

    if-gt v3, v1, :cond_5

    const/16 v3, 0x24

    invoke-virtual {p2, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Discovery;->read(II)[B

    move-result-object v3

    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Surface;

    invoke-direct {v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Surface;-><init>()V

    iput v2, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Surface;->address:I

    const/16 v2, 0x10

    invoke-static {v3, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;->word([BI)I

    move-result v6

    iput v6, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Surface;->next:I

    const/16 v6, 0x14

    invoke-static {v3, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;->word([BI)I

    move-result v3

    iput v3, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Surface;->group:I

    iget v3, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Surface;->group:I

    invoke-virtual {p2, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Discovery;->read(II)[B

    move-result-object v3

    move v6, v2

    :goto_2
    const/16 v7, 0x30

    if-ge v6, v7, :cond_3

    aget-byte v8, v3, v6

    if-eqz v8, :cond_3

    aget-byte v7, v3, v6

    const/16 v8, 0x20

    if-lt v7, v8, :cond_2

    aget-byte v7, v3, v6

    const/16 v8, 0x7e

    if-gt v7, v8, :cond_2

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_2
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Native material name"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    if-eq v6, v2, :cond_4

    if-eq v6, v7, :cond_4

    new-instance v7, Ljava/lang/String;

    add-int/lit8 v6, v6, -0x10

    sget-object v8, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v7, v3, v2, v6, v8}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    iput-object v7, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Surface;->name:Ljava/lang/String;

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Layout;->surfaces:Ljava/util/List;

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget v2, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Surface;->next:I

    goto :goto_1

    :cond_4
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Native material name bounds"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_5
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Native surface list"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_6
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;->layouts:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 23
    return-void

    .line 21
    :cond_7
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Native UV channel bounds"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 20
    :cond_8
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Native fade group"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method read([[BI)Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Result;
    .locals 28
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 43
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Result;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Result;-><init>()V

    add-int/lit8 v1, p2, 0x1

    aget-object v2, p1, p2

    add-int/lit8 v3, v1, 0x1

    aget-object v1, p1, v1

    .line 44
    move-object/from16 v4, p0

    iget-object v5, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;->layouts:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_a

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Layout;

    add-int/lit8 v7, v3, 0x1

    aget-object v3, p1, v3

    const/4 v8, 0x0

    invoke-static {v3, v8}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;->word([BI)I

    move-result v3

    iget v9, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Layout;->first:I

    if-ne v3, v9, :cond_9

    add-int/lit8 v3, v7, 0x1

    aget-object v7, p1, v7

    invoke-static {v7, v8}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;->word([BI)I

    move-result v7

    iget v9, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Layout;->groupSource:I

    if-ne v7, v9, :cond_9

    iget v7, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Layout;->groupSource:I

    if-eqz v7, :cond_1

    add-int/lit8 v7, v3, 0x1

    aget-object v3, p1, v3

    invoke-static {v3, v8}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;->word([BI)I

    move-result v3

    iget v9, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Layout;->groupId:I

    if-ne v3, v9, :cond_0

    move v3, v7

    goto :goto_1

    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Native surface group changed"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    :goto_1
    add-int/lit8 v7, v3, 0x1

    aget-object v3, p1, v3

    invoke-static {v3, v8}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;->number([BI)F

    move-result v3

    add-int/lit8 v9, v7, 0x1

    aget-object v7, p1, v7

    invoke-static {v7, v8}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;->word([BI)I

    move-result v10

    iget v11, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Layout;->uvPointer:I

    if-ne v10, v11, :cond_8

    const/4 v10, 0x4

    invoke-static {v7, v10}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;->word([BI)I

    move-result v7

    iget v10, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Layout;->uvCount:I

    if-ne v7, v10, :cond_8

    iget v7, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Layout;->uvCount:I

    if-nez v7, :cond_2

    const/4 v7, 0x0

    goto :goto_2

    :cond_2
    add-int/lit8 v7, v9, 0x1

    aget-object v9, p1, v9

    move-object/from16 v27, v9

    move v9, v7

    move-object/from16 v7, v27

    :goto_2
    new-instance v10, Ljava/util/HashMap;

    invoke-direct {v10}, Ljava/util/HashMap;-><init>()V

    .line 45
    iget-object v11, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Layout;->surfaces:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_3
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_7

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Surface;

    add-int/lit8 v13, v9, 0x1

    aget-object v9, p1, v9

    add-int/lit8 v14, v13, 0x1

    aget-object v13, p1, v13

    const/16 v15, 0x10

    invoke-static {v9, v15}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;->word([BI)I

    move-result v15

    iget v8, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Surface;->next:I

    if-ne v15, v8, :cond_6

    const/16 v8, 0x14

    invoke-static {v9, v8}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;->word([BI)I

    move-result v8

    iget v15, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Surface;->group:I

    if-ne v8, v15, :cond_6

    invoke-static {v9, v13, v3, v2, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;->alpha([B[BF[B[B)F

    move-result v8

    const/16 v9, 0x28

    invoke-static {v13, v9}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;->half([BI)I

    move-result v9

    iget v15, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Layout;->uvCount:I

    const/16 v23, 0x1

    if-ge v9, v15, :cond_3

    mul-int/lit8 v9, v9, 0x40

    invoke-static {v7, v9}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;->uv([BI)[F

    move-result-object v9

    const/4 v15, 0x0

    aget v16, v9, v15

    aget v9, v9, v23

    move/from16 v15, v16

    goto :goto_4

    :cond_3
    const/16 v16, 0x0

    move/from16 v9, v16

    move v15, v9

    :goto_4
    invoke-static {v13, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;->diffuse([B[B)[F

    move-result-object v24

    move-object/from16 v25, v2

    const/16 v2, 0x50

    move/from16 v26, v3

    const/16 v3, 0x20

    invoke-static {v13, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;->color([B[BII)[F

    move-result-object v2

    const/16 v3, 0x60

    const/16 v4, 0x40

    invoke-static {v13, v1, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;->color([B[BII)[F

    move-result-object v3

    iget-object v4, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Surface;->name:Ljava/lang/String;

    new-instance v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Value;

    move-object/from16 v16, v12

    move/from16 v17, v8

    move/from16 v18, v15

    move/from16 v19, v9

    move-object/from16 v20, v24

    move-object/from16 v21, v2

    move-object/from16 v22, v3

    invoke-direct/range {v16 .. v22}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Value;-><init>(FFF[F[F[F)V

    invoke-interface {v10, v4, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Value;

    if-eqz v4, :cond_5

    iget v12, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Value;->alpha:F

    cmpl-float v8, v12, v8

    if-nez v8, :cond_4

    iget v8, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Value;->u:F

    cmpl-float v8, v8, v15

    if-nez v8, :cond_4

    iget v8, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Value;->v:F

    cmpl-float v8, v8, v9

    if-nez v8, :cond_4

    iget v8, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Value;->red:F

    const/4 v9, 0x0

    aget v12, v24, v9

    cmpl-float v8, v8, v12

    if-nez v8, :cond_4

    iget v8, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Value;->green:F

    aget v12, v24, v23

    cmpl-float v8, v8, v12

    if-nez v8, :cond_4

    iget v8, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Value;->blue:F

    const/4 v12, 0x2

    aget v12, v24, v12

    cmpl-float v8, v8, v12

    if-nez v8, :cond_4

    iget-object v8, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Value;->ambient:[F

    invoke-static {v8, v2}, Ljava/util/Arrays;->equals([F[F)Z

    move-result v2

    if-eqz v2, :cond_4

    iget-object v2, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Value;->emission:[F

    invoke-static {v2, v3}, Ljava/util/Arrays;->equals([F[F)Z

    move-result v2

    if-eqz v2, :cond_4

    goto :goto_5

    :cond_4
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Conflicting native material instances"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_5
    const/4 v9, 0x0

    :goto_5
    move-object/from16 v4, p0

    move v8, v9

    move v9, v14

    move-object/from16 v2, v25

    move/from16 v3, v26

    goto/16 :goto_3

    :cond_6
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Native surface resource changed"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_7
    move-object/from16 v25, v2

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Result;->nodes:Ljava/util/Map;

    iget v3, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Layout;->owner:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v10}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v4

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    move-object/from16 v4, p0

    move v3, v9

    move-object/from16 v2, v25

    goto/16 :goto_0

    .line 44
    :cond_8
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Native UV channels changed"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_9
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Native surface owner changed"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 46
    :cond_a
    iput v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Result;->next:I

    return-object v0
.end method

.method requests(Ljava/util/List;Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 25
    const v0, 0x72a420

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v0, 0x400

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const v0, 0x72a620

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v0, 0x180

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 26
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;->layouts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Layout;

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Layout;->owner:I

    add-int/lit8 v2, v2, 0x14

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v2, 0x4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {p2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Layout;->owner:I

    add-int/lit16 v3, v3, 0x1e8

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {p2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Layout;->groupSource:I

    const/16 v4, 0x70

    if-eqz v3, :cond_1

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Layout;->groupSource:I

    add-int/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {p2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Layout;->groupId:I

    mul-int/lit16 v3, v3, 0x80

    const v5, 0x728420

    add-int/2addr v3, v5

    add-int/lit8 v3, v3, 0x78

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p2, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Layout;->owner:I

    add-int/lit16 v2, v2, 0x1a8

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v2, 0x8

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p2, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Layout;->uvCount:I

    if-lez v2, :cond_2

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Layout;->uvPointer:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Layout;->uvCount:I

    mul-int/lit8 v2, v2, 0x40

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p2, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Layout;->surfaces:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Surface;

    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Surface;->address:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v3, 0x24

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {p2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Surface;->group:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p2, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 27
    :cond_3
    return-void
.end method
