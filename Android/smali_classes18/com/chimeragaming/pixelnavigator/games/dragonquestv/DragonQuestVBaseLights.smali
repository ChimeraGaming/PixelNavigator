.class public final Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights;
.super Ljava/lang/Object;
.source "DragonQuestVBaseLights.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Binding;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Environment;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Base;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Selected;
    }
.end annotation


# static fields
.field public static final NONE:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Base;


# instance fields
.field final bindings:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Binding;",
            ">;"
        }
    .end annotation
.end field

.field final environments:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Environment;",
            ">;"
        }
    .end annotation
.end field

.field final modes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field values:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Base;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 6
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Base;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Base;-><init>([F[[F)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights;->NONE:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Base;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights;->bindings:Ljava/util/List;

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights;->environments:Ljava/util/Map;

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights;->modes:Ljava/util/Map;

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights;->values:Ljava/util/Map;

    return-void
.end method

.method static word([BI)I
    .locals 0

    .line 29
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->word([BI)I

    move-result p0

    return p0
.end method


# virtual methods
.method discover(IILcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Discovery;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 31
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Binding;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Binding;-><init>()V

    iput p1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Binding;->owner:I

    iput p2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Binding;->geometry:I

    add-int/lit8 v1, p1, 0x10

    const/4 v2, 0x4

    invoke-virtual {p3, v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Discovery;->read(II)[B

    move-result-object v1

    const/4 v3, 0x0

    invoke-static {v1, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights;->word([BI)I

    move-result v1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Binding;->context:I

    add-int/lit8 p1, p1, 0x1c

    invoke-virtual {p3, p1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Discovery;->read(II)[B

    move-result-object p1

    invoke-static {p1, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights;->word([BI)I

    move-result p1

    iput p1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Binding;->override:I

    add-int/lit8 p2, p2, 0x30

    invoke-virtual {p3, p2, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Discovery;->read(II)[B

    move-result-object p1

    invoke-static {p1, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights;->word([BI)I

    move-result p1

    const p2, 0xffff

    and-int/2addr p1, p2

    iput p1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Binding;->flags:I

    .line 32
    iget p1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Binding;->context:I

    const/16 p2, 0x538

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->address(II)Z

    move-result p1

    if-eqz p1, :cond_5

    iget p1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Binding;->context:I

    add-int/lit16 p1, p1, 0x534

    const/4 p2, 0x1

    invoke-virtual {p3, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Discovery;->read(II)[B

    move-result-object p1

    aget-byte p1, p1, v3

    and-int/lit16 p1, p1, 0xff

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights;->modes:Ljava/util/Map;

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Binding;->context:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v1, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 33
    if-eqz p1, :cond_4

    iget p1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Binding;->flags:I

    and-int/2addr p1, p2

    if-nez p1, :cond_4

    iget p1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Binding;->override:I

    if-eqz p1, :cond_0

    iget p1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Binding;->override:I

    goto :goto_0

    :cond_0
    iget p1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Binding;->context:I

    add-int/lit16 p1, p1, 0x280

    :goto_0
    iput p1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Binding;->environment:I

    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights;->environments:Ljava/util/Map;

    iget p2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Binding;->environment:I

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Environment;

    if-nez p1, :cond_4

    new-instance p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Environment;

    invoke-direct {p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Environment;-><init>()V

    iget p2, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Binding;->environment:I

    iput p2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Environment;->address:I

    iget p2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Environment;->address:I

    const/16 v1, 0xa0

    invoke-virtual {p3, p2, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Discovery;->read(II)[B

    move-result-object p2

    iput-object p2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Environment;->header:[B

    iget-object p2, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Environment;->header:[B

    const/16 p3, 0x90

    invoke-static {p2, p3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights;->word([BI)I

    move-result p2

    if-ltz p2, :cond_3

    const/16 p3, 0x20

    if-gt p2, p3, :cond_3

    new-array p3, p2, [I

    iput-object p3, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Environment;->pointers:[I

    :goto_1
    if-ge v3, p2, :cond_2

    iget-object p3, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Environment;->pointers:[I

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Environment;->header:[B

    mul-int/lit8 v2, v3, 0x4

    add-int/lit8 v2, v2, 0x10

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights;->word([BI)I

    move-result v1

    aput v1, p3, v3

    iget-object p3, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Environment;->pointers:[I

    aget p3, p3, v3

    const/16 v1, 0x50

    invoke-static {p3, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors;->address(II)Z

    move-result p3

    if-eqz p3, :cond_1

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Native normal-light pointer"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights;->environments:Ljava/util/Map;

    iget p3, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Environment;->address:I

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-interface {p2, p3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    :cond_3
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Native normal-light count"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 34
    :cond_4
    :goto_2
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights;->bindings:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 35
    return-void

    .line 32
    :cond_5
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Native normal-light context"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method read([[BI)I
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 41
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights;->modes:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move/from16 v2, p2

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    add-int/lit8 v5, v2, 0x1

    aget-object v2, p1, v2

    aget-byte v2, v2, v4

    and-int/lit16 v2, v2, 0xff

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-ne v2, v3, :cond_0

    move v2, v5

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Native normal-light mode changed"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 42
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights;->environments:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/16 v6, 0xc

    if-eqz v5, :cond_9

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Environment;

    add-int/lit8 v7, v2, 0x1

    aget-object v2, p1, v2

    const/16 v8, 0x90

    invoke-static {v2, v8}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights;->word([BI)I

    move-result v8

    iget-object v9, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Environment;->pointers:[I

    array-length v9, v9

    if-ne v8, v9, :cond_8

    const/4 v8, 0x4

    new-array v9, v8, [F

    move v10, v4

    :goto_2
    if-ge v10, v8, :cond_2

    mul-int/lit8 v11, v10, 0x4

    invoke-static {v2, v11}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;->number([BI)F

    move-result v11

    aput v11, v9, v10

    add-int/lit8 v10, v10, 0x1

    goto :goto_2

    :cond_2
    iget-object v8, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Environment;->pointers:[I

    array-length v8, v8

    new-array v10, v8, [[F

    move v11, v4

    :goto_3
    if-ge v11, v8, :cond_7

    mul-int/lit8 v12, v11, 0x4

    add-int/lit8 v12, v12, 0x10

    invoke-static {v2, v12}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights;->word([BI)I

    move-result v12

    iget-object v13, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Environment;->pointers:[I

    aget v13, v13, v11

    if-ne v12, v13, :cond_6

    add-int/lit8 v12, v7, 0x1

    aget-object v7, p1, v7

    const/16 v13, 0x30

    invoke-static {v7, v13}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights;->word([BI)I

    move-result v13

    if-ltz v13, :cond_5

    const/4 v14, 0x2

    if-gt v13, v14, :cond_5

    const/16 v14, 0x14

    new-array v14, v14, [F

    aput-object v14, v10, v11

    move v14, v4

    :goto_4
    const/16 v15, 0x13

    if-ge v14, v15, :cond_4

    if-eq v14, v6, :cond_3

    aget-object v15, v10, v11

    mul-int/lit8 v4, v14, 0x4

    invoke-static {v7, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials;->number([BI)F

    move-result v4

    aput v4, v15, v14

    :cond_3
    add-int/lit8 v14, v14, 0x1

    const/4 v4, 0x0

    goto :goto_4

    :cond_4
    aget-object v4, v10, v11

    invoke-static {v13}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v7

    aput v7, v4, v6

    add-int/lit8 v11, v11, 0x1

    move v7, v12

    const/4 v4, 0x0

    goto :goto_3

    :cond_5
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Native normal-light kind"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_6
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Native normal-light binding changed"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_7
    iget v2, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Environment;->address:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Base;

    invoke-direct {v4, v9, v10}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Base;-><init>([F[[F)V

    invoke-interface {v1, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move v2, v7

    const/4 v4, 0x0

    goto/16 :goto_1

    :cond_8
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Native normal-light list changed"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 43
    :cond_9
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights;->bindings:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_5
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_b

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Binding;

    add-int/lit8 v7, v2, 0x1

    aget-object v2, p1, v2

    const/4 v8, 0x0

    invoke-static {v2, v8}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights;->word([BI)I

    move-result v9

    iget v10, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Binding;->context:I

    if-ne v9, v10, :cond_a

    invoke-static {v2, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights;->word([BI)I

    move-result v2

    iget v9, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Binding;->override:I

    if-ne v2, v9, :cond_a

    add-int/lit8 v2, v7, 0x1

    aget-object v7, p1, v7

    invoke-static {v7, v8}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights;->word([BI)I

    move-result v7

    const v9, 0xffff

    and-int/2addr v7, v9

    iget v9, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Binding;->flags:I

    if-ne v7, v9, :cond_a

    iget v7, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Binding;->owner:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Binding;->environment:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    sget-object v9, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights;->NONE:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Base;

    invoke-interface {v1, v5, v9}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Base;

    invoke-interface {v3, v7, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_5

    :cond_a
    new-instance v1, Ljava/io/IOException;

    const-string v2, "Native normal-light owner changed"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_b
    iput-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights;->values:Ljava/util/Map;

    return v2
.end method

.method requests(Ljava/util/List;Ljava/util/List;)V
    .locals 5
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

    .line 37
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights;->modes:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    add-int/lit16 v1, v1, 0x534

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights;->environments:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Environment;

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Environment;->address:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v2, 0xa0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p2, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Environment;->pointers:[I

    array-length v2, v1

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v2, :cond_1

    aget v4, v1, v3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {p1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v4, 0x50

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {p2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 38
    :cond_2
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights;->bindings:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Binding;

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Binding;->owner:I

    const/16 v3, 0x10

    add-int/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p2, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Binding;->geometry:I

    add-int/lit8 v1, v1, 0x30

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v1, 0x4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 39
    :cond_3
    return-void
.end method

.method value(I)Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Base;
    .locals 2

    .line 45
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights;->values:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights;->NONE:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Base;

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Base;

    return-object p1
.end method
