.class final Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;
.super Ljava/lang/Object;
.source "PrecursorState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "OrbSnapshot"
.end annotation


# instance fields
.field private final actorLinks:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final records:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/util/Map;Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 368
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 369
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;->records:Ljava/util/Map;

    .line 370
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;->actorLinks:Ljava/util/Map;

    .line 371
    return-void
.end method

.method static synthetic access$000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;)Ljava/util/Map;
    .locals 0

    .line 365
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;->actorLinks:Ljava/util/Map;

    return-object p0
.end method


# virtual methods
.method actorComplete(I)Z
    .locals 3

    .line 374
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;->records:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, p1, v2}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    ushr-int/lit8 p1, p1, 0x10

    and-int/lit8 p1, p1, 0x40

    if-eqz p1, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method collected(ILjava/lang/String;II)I
    .locals 6

    .line 383
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;->records:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    .line 384
    const/4 v0, -0x1

    if-nez p1, :cond_0

    return v0

    .line 385
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    ushr-int/lit8 v1, v1, 0x10

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const v2, 0xffff

    and-int/2addr p1, v2

    .line 387
    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x4

    const/4 v5, 0x0

    sparse-switch v2, :sswitch_data_0

    :cond_1
    goto :goto_0

    :sswitch_0
    const-string v2, "orb_crate"

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    move p2, v3

    goto :goto_1

    :sswitch_1
    const-string v2, "plant-boss"

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    const/4 p2, 0x2

    goto :goto_1

    :sswitch_2
    const-string v2, "orb"

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    move p2, v5

    goto :goto_1

    :sswitch_3
    const-string v2, "gnawer"

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    move p2, v4

    goto :goto_1

    :sswitch_4
    const-string v2, "orb-cache-top"

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    const/4 p2, 0x3

    goto :goto_1

    :goto_0
    move p2, v0

    :goto_1
    packed-switch p2, :pswitch_data_0

    .line 402
    return v0

    .line 399
    :pswitch_0
    and-int/lit8 p2, v1, 0x20

    if-nez p2, :cond_2

    move p1, v5

    goto :goto_2

    :cond_2
    and-int/2addr p1, p4

    invoke-static {p1}, Ljava/lang/Integer;->bitCount(I)I

    move-result p1

    sub-int p1, p3, p1

    .line 400
    :goto_2
    goto :goto_4

    .line 396
    :pswitch_1
    nop

    .line 397
    goto :goto_4

    .line 393
    :pswitch_2
    ushr-int/lit8 p1, p1, 0x8

    .line 394
    goto :goto_4

    .line 389
    :pswitch_3
    and-int/lit8 p1, v1, 0x4

    if-eqz p1, :cond_3

    move p1, v3

    goto :goto_3

    :cond_3
    move p1, v5

    .line 390
    :goto_3
    nop

    .line 404
    :goto_4
    if-ltz p1, :cond_4

    if-gt p1, p3, :cond_4

    move v0, p1

    :cond_4
    return v0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x58afe4e4 -> :sswitch_4
        -0x4a00db36 -> :sswitch_3
        0x1aedf -> :sswitch_2
        0x4cda4d8f -> :sswitch_1
        0x73d99263 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method crateIntact(I)Z
    .locals 1

    .line 378
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;->records:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    .line 379
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    ushr-int/lit8 v0, v0, 0x10

    and-int/lit8 v0, v0, 0x15

    if-nez v0, :cond_0

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    and-int/lit16 p1, p1, 0xff

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method
