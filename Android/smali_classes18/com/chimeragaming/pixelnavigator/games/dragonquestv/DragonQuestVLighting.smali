.class public final Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting;
.super Ljava/lang/Object;
.source "DragonQuestVLighting.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;
    }
.end annotation


# static fields
.field public static final NONE:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;


# instance fields
.field pointer:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 7
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;

    const/16 v1, 0x14

    new-array v1, v1, [F

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;-><init>([FIZ)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting;->NONE:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static decode([B)Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 28
    if-eqz p0, :cond_7

    array-length v0, p0

    const/16 v1, 0x50

    if-ne v0, v1, :cond_7

    const/16 v0, 0x30

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->word([BI)I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v2, 0x2

    if-ne v0, v2, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Native point/spot kind"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    :goto_0
    const/16 v2, 0x14

    new-array v3, v2, [F

    const/4 v4, 0x0

    :goto_1
    const/16 v5, 0xc

    if-ge v4, v2, :cond_5

    if-ne v4, v5, :cond_2

    goto :goto_2

    :cond_2
    mul-int/lit8 v5, v4, 0x4

    invoke-static {p0, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->word([BI)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v5

    aput v5, v3, v4

    const/16 v5, 0x13

    if-eq v4, v5, :cond_4

    aget v5, v3, v4

    invoke-static {v5}, Ljava/lang/Float;->isFinite(F)Z

    move-result v5

    if-eqz v5, :cond_3

    aget v5, v3, v4

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    const v6, 0x49742400    # 1000000.0f

    cmpl-float v5, v5, v6

    if-gtz v5, :cond_3

    goto :goto_2

    :cond_3
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Native light value"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_5
    invoke-static {v0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p0

    aput p0, v3, v5

    const/16 p0, 0xd

    aget p0, v3, p0

    const/4 v2, 0x0

    cmpg-float p0, p0, v2

    if-lez p0, :cond_6

    new-instance p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;

    invoke-direct {p0, v3, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;-><init>([FIZ)V

    return-object p0

    :cond_6
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Native light radius"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_7
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Native light record"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method blockCount()I
    .locals 1

    .line 31
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting;->pointer:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    :goto_0
    return v0
.end method

.method discover(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Discovery;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 25
    const v0, 0x72bb94

    const/16 v1, 0x8

    invoke-virtual {p1, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Discovery;->read(II)[B

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->word([BI)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting;->pointer:I

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting;->pointer:I

    if-eqz p1, :cond_1

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting;->pointer:I

    const/16 v0, 0x50

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->address(II)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Native light address"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    :goto_0
    return-void
.end method

.method read([[BI)Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 30
    aget-object v0, p1, p2

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->word([BI)I

    move-result v1

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting;->pointer:I

    if-ne v1, v2, :cond_2

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting;->pointer:I

    if-eqz v1, :cond_1

    const/4 v1, 0x4

    aget-byte v0, v0, v1

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    add-int/lit8 p2, p2, 0x1

    aget-object p1, p1, p2

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting;->decode([B)Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;

    move-result-object p1

    return-object p1

    :cond_1
    :goto_0
    sget-object p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting;->NONE:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;

    return-object p1

    :cond_2
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Native light binding changed"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method requests(Ljava/util/List;Ljava/util/List;)V
    .locals 1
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

    .line 26
    const v0, 0x72bb94

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v0, 0x8

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting;->pointer:I

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting;->pointer:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 p1, 0x50

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method
