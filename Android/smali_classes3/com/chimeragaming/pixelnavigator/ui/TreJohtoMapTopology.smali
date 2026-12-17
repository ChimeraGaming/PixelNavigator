.class public final Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;
.super Ljava/lang/Object;
.source "TreJohtoMapTopology.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$MapSize;,
        Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Link;,
        Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;
    }
.end annotation


# instance fields
.field private final components:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;",
            ">;>;"
        }
    .end annotation
.end field

.field private inconsistentConnections:I

.field private final links:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Link;",
            ">;>;"
        }
    .end annotation
.end field

.field private final placements:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;",
            ">;"
        }
    .end annotation
.end field

.field private final sizes:Ljava/util/TreeMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/TreeMap<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$MapSize;",
            ">;"
        }
    .end annotation
.end field

.field private final warps:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->sizes:Ljava/util/TreeMap;

    .line 54
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->links:Ljava/util/Map;

    .line 55
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->warps:Ljava/util/Map;

    .line 56
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->placements:Ljava/util/Map;

    .line 57
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->components:Ljava/util/Map;

    return-void
.end method

.method public static key(II)I
    .locals 0

    .line 61
    shl-int/lit8 p0, p0, 0x10

    or-int/2addr p0, p1

    return p0
.end method

.method static synthetic lambda$addConnection$0(Ljava/lang/Integer;)Ljava/util/List;
    .locals 0

    .line 79
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method static synthetic lambda$addConnection$1(Ljava/lang/Integer;)Ljava/util/List;
    .locals 0

    .line 83
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method static synthetic lambda$addWarp$2(Ljava/lang/Integer;)Ljava/util/List;
    .locals 0

    .line 88
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method private static placement(ILcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$MapSize;III)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;
    .locals 9

    .line 154
    new-instance v8, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;

    ushr-int/lit8 v1, p0, 0x10

    const v0, 0xffff

    and-int v2, p0, v0

    iget v3, p1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$MapSize;->width:I

    iget v4, p1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$MapSize;->height:I

    move-object v0, v8

    move v5, p2

    move v6, p3

    move v7, p4

    invoke-direct/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;-><init>(IIIIIII)V

    return-object v8
.end method

.method private static reverse(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 158
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const-string v1, "north"

    const-string v2, "west"

    const-string v3, "east"

    sparse-switch v0, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x2

    goto :goto_1

    :sswitch_1
    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_1

    :sswitch_2
    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    goto :goto_1

    :goto_0
    const/4 p0, -0x1

    :goto_1
    packed-switch p0, :pswitch_data_0

    .line 162
    return-object v1

    .line 161
    :pswitch_0
    const-string p0, "south"

    return-object p0

    .line 160
    :pswitch_1
    return-object v3

    .line 159
    :pswitch_2
    return-object v2

    :sswitch_data_0
    .sparse-switch
        0x2f63fd -> :sswitch_2
        0x37a1af -> :sswitch_1
        0x6424905 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public addConnection(IILjava/lang/String;III)V
    .locals 1

    .line 73
    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->key(II)I

    move-result p1

    .line 74
    invoke-static {p5, p6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->key(II)I

    move-result p2

    .line 75
    const-string p5, "north"

    invoke-virtual {p5, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p5

    if-nez p5, :cond_0

    const-string p5, "south"

    invoke-virtual {p5, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p5

    if-nez p5, :cond_0

    .line 76
    const-string p5, "east"

    invoke-virtual {p5, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p5

    if-nez p5, :cond_0

    const-string p5, "west"

    invoke-virtual {p5, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p5

    if-nez p5, :cond_0

    .line 77
    return-void

    .line 79
    :cond_0
    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->links:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p6

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {p5, p6, v0}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Ljava/util/List;

    new-instance p6, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Link;

    invoke-direct {p6, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Link;-><init>(IILjava/lang/String;I)V

    .line 80
    invoke-interface {p5, p6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 83
    iget-object p5, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->links:Ljava/util/Map;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p6

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$$ExternalSyntheticLambda2;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$$ExternalSyntheticLambda2;-><init>()V

    invoke-interface {p5, p6, v0}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Ljava/util/List;

    new-instance p6, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Link;

    .line 84
    invoke-static {p3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->reverse(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    neg-int p4, p4

    invoke-direct {p6, p2, p1, p3, p4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Link;-><init>(IILjava/lang/String;I)V

    invoke-interface {p5, p6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 85
    return-void
.end method

.method public addMap(IIII)V
    .locals 1

    .line 65
    const/4 v0, 0x1

    if-lt p3, v0, :cond_0

    if-lt p4, v0, :cond_0

    const/16 v0, 0x100

    if-gt p3, v0, :cond_0

    if-gt p4, v0, :cond_0

    .line 68
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->sizes:Ljava/util/TreeMap;

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->key(II)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    new-instance p2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$MapSize;

    invoke-direct {p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$MapSize;-><init>(II)V

    invoke-virtual {v0, p1, p2}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 69
    return-void

    .line 66
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Invalid native map dimensions"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public addWarp(IIII)V
    .locals 1

    .line 88
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->warps:Ljava/util/Map;

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->key(II)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    new-instance p2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$$ExternalSyntheticLambda0;

    invoke-direct {p2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 89
    invoke-static {p3, p4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->key(II)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 90
    return-void
.end method

.method public build()V
    .locals 14

    .line 98
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->placements:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 99
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->components:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 100
    const/4 v0, 0x0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->inconsistentConnections:I

    .line 101
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->sizes:Ljava/util/TreeMap;

    invoke-virtual {v1}, Ljava/util/TreeMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 102
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    .line 103
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->placements:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_0

    .line 104
    :cond_0
    new-instance v4, Ljava/util/ArrayDeque;

    invoke-direct {v4}, Ljava/util/ArrayDeque;-><init>()V

    .line 105
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 106
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$MapSize;

    .line 107
    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->placements:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v3, v2, v0, v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->placement(ILcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$MapSize;III)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;

    move-result-object v2

    invoke-interface {v6, v7, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 108
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    .line 109
    :goto_1
    invoke-virtual {v4}, Ljava/util/ArrayDeque;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_7

    .line 110
    invoke-virtual {v4}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 111
    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->placements:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;

    .line 112
    iget-object v7, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->links:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v8

    invoke-interface {v7, v2, v8}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Link;

    .line 113
    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->sizes:Ljava/util/TreeMap;

    iget v9, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Link;->target:I

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$MapSize;

    .line 114
    if-nez v8, :cond_1

    goto :goto_2

    .line 115
    :cond_1
    iget v9, v6, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->x:I

    .line 116
    iget v10, v6, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->y:I

    .line 117
    iget-object v11, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Link;->direction:Ljava/lang/String;

    invoke-virtual {v11}, Ljava/lang/String;->hashCode()I

    move-result v12

    const/4 v13, 0x1

    sparse-switch v12, :sswitch_data_0

    :cond_2
    goto :goto_3

    :sswitch_0
    const-string v12, "south"

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_2

    const/4 v11, 0x2

    goto :goto_4

    :sswitch_1
    const-string v12, "north"

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_2

    const/4 v11, 0x3

    goto :goto_4

    :sswitch_2
    const-string v12, "west"

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_2

    move v11, v13

    goto :goto_4

    :sswitch_3
    const-string v12, "east"

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_2

    move v11, v0

    goto :goto_4

    :goto_3
    const/4 v11, -0x1

    :goto_4
    packed-switch v11, :pswitch_data_0

    .line 122
    goto :goto_2

    .line 121
    :pswitch_0
    iget v11, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Link;->offset:I

    add-int/2addr v9, v11

    iget v11, v8, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$MapSize;->height:I

    sub-int/2addr v10, v11

    goto :goto_5

    .line 120
    :pswitch_1
    iget v11, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Link;->offset:I

    add-int/2addr v9, v11

    iget v11, v6, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->height:I

    add-int/2addr v10, v11

    goto :goto_5

    .line 119
    :pswitch_2
    iget v11, v8, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$MapSize;->width:I

    sub-int/2addr v9, v11

    iget v11, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Link;->offset:I

    add-int/2addr v10, v11

    goto :goto_5

    .line 118
    :pswitch_3
    iget v11, v6, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->width:I

    add-int/2addr v9, v11

    iget v11, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Link;->offset:I

    add-int/2addr v10, v11

    .line 124
    :goto_5
    iget-object v11, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->placements:Ljava/util/Map;

    iget v12, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Link;->target:I

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-interface {v11, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;

    .line 125
    if-nez v11, :cond_3

    .line 126
    iget-object v11, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->placements:Ljava/util/Map;

    iget v12, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Link;->target:I

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    iget v13, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Link;->target:I

    .line 127
    invoke-static {v13, v8, v9, v10, v3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->placement(ILcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$MapSize;III)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;

    move-result-object v8

    .line 126
    invoke-interface {v11, v12, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 128
    iget v7, v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Link;->target:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    goto :goto_6

    .line 129
    :cond_3
    iget v7, v11, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->component:I

    if-ne v7, v3, :cond_5

    iget v7, v11, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->x:I

    if-ne v7, v9, :cond_4

    iget v7, v11, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->y:I

    if-eq v7, v10, :cond_5

    .line 130
    :cond_4
    iget v7, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->inconsistentConnections:I

    add-int/2addr v7, v13

    iput v7, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->inconsistentConnections:I

    .line 132
    :cond_5
    :goto_6
    goto/16 :goto_2

    .line 133
    :cond_6
    goto/16 :goto_1

    .line 134
    :cond_7
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->placements:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_7
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_9

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;

    .line 135
    iget v6, v4, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->component:I

    if-ne v6, v3, :cond_8

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 136
    :cond_8
    goto :goto_7

    .line 137
    :cond_9
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->components:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v5}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 138
    goto/16 :goto_0

    .line 139
    :cond_a
    return-void

    :sswitch_data_0
    .sparse-switch
        0x2f63fd -> :sswitch_3
        0x37a1af -> :sswitch_2
        0x6424905 -> :sswitch_1
        0x688c9cd -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public component(II)Ljava/util/Collection;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ljava/util/Collection<",
            "Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;",
            ">;"
        }
    .end annotation

    .line 146
    invoke-virtual {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->placement(II)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;

    move-result-object p1

    .line 147
    if-nez p1, :cond_0

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1

    .line 148
    :cond_0
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->components:Ljava/util/Map;

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;->component:I

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Collection;

    return-object p1
.end method

.method public hasWarp(IIII)Z
    .locals 1

    .line 93
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->warps:Ljava/util/Map;

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->key(II)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    .line 94
    if-eqz p1, :cond_0

    invoke-static {p3, p4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->key(II)I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public inconsistentConnectionCount()I
    .locals 1

    .line 151
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->inconsistentConnections:I

    return v0
.end method

.method public placement(II)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;
    .locals 1

    .line 142
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->placements:Ljava/util/Map;

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;->key(II)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Placement;

    return-object p1
.end method
