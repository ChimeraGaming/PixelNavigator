.class public final Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;
.super Ljava/lang/Object;
.source "CrownRamActions.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Memory;,
        Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Member;,
        Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Change;
    }
.end annotation


# static fields
.field private static final BAG:J = 0x203b9c8L

.field private static final BASE_STATS:J = 0x9bd18dcL

.field private static final CAPACITY:[I

.field private static final HEAL_CHECK:J = 0x9238fb1L

.field private static final ITEMS:J = 0x9bc6dd0L

.field private static final OFFSET:[I

.field private static final PARTY:J = 0x203b788L

.field private static final PERCENT:J = 0x9bc3a24L

.field private static final RECORD:I = 0x24

.field private static final REGISTERED:J = 0x203c102L

.field private static final REVIVE_CHECK:J = 0x9239019L

.field private static final ROUTINES:[J

.field private static final SIGNATURES:[Ljava/lang/String;

.field private static final SLOTS:I = 0x9


# instance fields
.field private final changes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Long;",
            "Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Change;",
            ">;"
        }
    .end annotation
.end field

.field private final memory:Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Memory;

.field private verified:Z


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 28
    const/16 v0, 0x326

    const/16 v1, 0x378

    const/4 v2, 0x0

    const/16 v3, 0x142

    const/16 v4, 0x2d4

    filled-new-array {v2, v3, v4, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->OFFSET:[I

    const/16 v0, 0x64

    const/16 v1, 0x14

    const/16 v2, 0x50

    filled-new-array {v2, v0, v1, v1, v0}, [I

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->CAPACITY:[I

    .line 30
    const/4 v0, 0x6

    new-array v0, v0, [J

    fill-array-data v0, :array_0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->ROUTINES:[J

    .line 31
    const-string v5, "70b5c300134c1b189b00e418a388db05"

    const-string v6, "c3001b1a1a01084b9b18293310b51c78"

    const-string v1, "f0b5c64600b5364b8ab00093354b1a68"

    const-string v2, "f8b504000e00fff715ff051e19d02301"

    const-string v3, "70b504000d00fff7ddfe00281ed02000"

    const-string v4, "f0b5c64600b5304d304b0f0000249846"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->SIGNATURES:[Ljava/lang/String;

    return-void

    :array_0
    .array-data 8
        0x9202ae0
        0x92399d8
        0x9239a70
        0x92389a8
        0x9238fb0
        0x92526e4
    .end array-data
.end method

.method public constructor <init>()V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 88
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->changes:Ljava/util/Map;

    .line 37
    const-string v0, "com.chimeragaming.pixelnavigator.emulation.RetroArchMemoryClient"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    new-array v2, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    .line 38
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    sget-object v2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v2, v3}, [Ljava/lang/Class;

    move-result-object v2

    const-string v3, "read"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    sget-object v2, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const-class v3, [B

    filled-new-array {v2, v3}, [Ljava/lang/Class;

    move-result-object v2

    const-string v3, "write"

    invoke-virtual {v0, v3, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v7

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v2, "close"

    new-array v1, v1, [Ljava/lang/Class;

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v8

    .line 39
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$1;

    move-object v3, v0

    move-object v4, p0

    invoke-direct/range {v3 .. v8}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$1;-><init>(Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;Ljava/lang/reflect/Method;Ljava/lang/Object;Ljava/lang/reflect/Method;Ljava/lang/reflect/Method;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->memory:Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Memory;

    .line 44
    return-void
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Memory;)V
    .locals 1

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 88
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->changes:Ljava/util/Map;

    .line 45
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->memory:Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Memory;

    return-void
.end method

.method private add(I)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 101
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->quantity(I)I

    move-result v0

    const/4 v1, 0x1

    add-int/2addr v0, v1

    if-ne p1, v1, :cond_0

    const/16 v2, 0x63

    goto :goto_0

    :cond_0
    const/16 v2, 0x3e7

    :goto_0
    const-string v3, "There is no room in the Bag."

    if-gt v0, v2, :cond_3

    .line 102
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->pocket(I)[B

    move-result-object v0

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->slot([BI)I

    move-result v2

    .line 103
    if-gez v2, :cond_2

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->slot([BI)I

    move-result v4

    if-ltz v4, :cond_1

    invoke-static {v0, v4, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->half([BII)V

    add-int/lit8 p1, v4, 0x2

    invoke-static {v0, p1, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->half([BII)V

    move v2, v4

    goto :goto_1

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 104
    :cond_2
    :goto_1
    add-int/lit8 v2, v2, 0x2

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->half([BI)I

    move-result p1

    add-int/2addr p1, v1

    invoke-static {v0, v2, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->half([BII)V

    .line 105
    return-void

    .line 101
    :cond_3
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private cartridge()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 56
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->verified:Z

    if-eqz v0, :cond_0

    return-void

    .line 57
    :cond_0
    const/4 v0, 0x0

    :goto_0
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->ROUTINES:[J

    array-length v1, v1

    if-ge v0, v1, :cond_2

    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->ROUTINES:[J

    aget-wide v2, v1, v0

    const/16 v1, 0x10

    invoke-direct {p0, v2, v3, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->read(JI)[B

    move-result-object v1

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->hex([B)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->SIGNATURES:[Ljava/lang/String;

    aget-object v2, v2, v0

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "This Crown cartridge layout is unavailable."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 58
    :cond_2
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->verified:Z

    .line 59
    return-void
.end method

.method private change(JI)Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Change;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 89
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->changes:Ljava/util/Map;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Change;

    if-nez v0, :cond_0

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Change;

    invoke-direct {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->read(JI)[B

    move-result-object p3

    invoke-direct {v0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Change;-><init>(J[B)V

    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->changes:Ljava/util/Map;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {p3, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-object v0
.end method

.method private commit()V
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 149
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->guard()V

    .line 150
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->changes:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Change;

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Change;->before:[B

    iget-wide v3, v1, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Change;->at:J

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Change;->before:[B

    array-length v1, v1

    invoke-direct {p0, v3, v4, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->read(JI)[B

    move-result-object v1

    invoke-static {v2, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Game state changed."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 151
    :cond_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 153
    :try_start_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->changes:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Change;

    .line 154
    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Change;->before:[B

    iget-object v4, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Change;->after:[B

    invoke-static {v3, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_1

    .line 155
    :cond_2
    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Change;->before:[B

    array-length v3, v3

    const/4 v4, 0x0

    .line 156
    :goto_2
    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Change;->before:[B

    aget-byte v5, v5, v4

    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Change;->after:[B

    aget-byte v6, v6, v4

    if-ne v5, v6, :cond_3

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 157
    :cond_3
    :goto_3
    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Change;->before:[B

    add-int/lit8 v6, v3, -0x1

    aget-byte v5, v5, v6

    iget-object v7, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Change;->after:[B

    aget-byte v6, v7, v6

    if-ne v5, v6, :cond_4

    add-int/lit8 v3, v3, -0x1

    goto :goto_3

    .line 158
    :cond_4
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->guard()V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 159
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->memory:Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Memory;

    iget-wide v6, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Change;->at:J

    int-to-long v8, v4

    add-long/2addr v6, v8

    iget-object v8, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Change;->after:[B

    invoke-static {v8, v4, v3}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v3

    invoke-interface {v5, v6, v7, v3}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Memory;->write(J[B)V

    .line 160
    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Change;->after:[B

    iget-wide v4, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Change;->at:J

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Change;->after:[B

    array-length v2, v2

    invoke-direct {p0, v4, v5, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->read(JI)[B

    move-result-object v2

    invoke-static {v3, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 161
    goto :goto_1

    .line 160
    :cond_5
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "RAM update changed."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 166
    :cond_6
    nop

    .line 167
    return-void

    .line 162
    :catch_0
    move-exception v1

    .line 163
    invoke-static {v0}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    .line 164
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_7
    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Change;

    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Change;->after:[B

    iget-wide v4, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Change;->at:J

    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Change;->after:[B

    array-length v6, v6

    invoke-direct {p0, v4, v5, v6}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->read(JI)[B

    move-result-object v4

    invoke-static {v3, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3

    if-eqz v3, :cond_7

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->memory:Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Memory;

    iget-wide v4, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Change;->at:J

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Change;->before:[B

    invoke-interface {v3, v4, v5, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Memory;->write(J[B)V

    goto :goto_4

    .line 165
    :cond_8
    throw v1
.end method

.method private guard()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 62
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->cartridge()V

    .line 63
    const-wide/32 v0, 0x30030f0

    const/16 v2, 0x8

    invoke-direct {p0, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->read(JI)[B

    move-result-object v0

    .line 64
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->word([BI)J

    move-result-wide v2

    const-wide/32 v4, 0x8056535

    cmp-long v2, v2, v4

    if-nez v2, :cond_0

    const/4 v2, 0x4

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->word([BI)J

    move-result-wide v2

    const-wide/32 v4, 0x80565b5

    cmp-long v0, v2, v4

    if-nez v0, :cond_0

    const-wide/32 v2, 0x3000f9c

    const/4 v0, 0x1

    invoke-direct {p0, v2, v3, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->read(JI)[B

    move-result-object v0

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->u([BI)I

    move-result v0

    if-nez v0, :cond_0

    .line 65
    return-void

    .line 64
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Close the game\'s menus first."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static half([BI)I
    .locals 1

    .line 50
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->u([BI)I

    move-result v0

    add-int/lit8 p1, p1, 0x1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->u([BI)I

    move-result p0

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method private static half([BII)V
    .locals 1

    .line 52
    int-to-byte v0, p2

    aput-byte v0, p0, p1

    add-int/lit8 p1, p1, 0x1

    shr-int/lit8 p2, p2, 0x8

    int-to-byte p2, p2

    aput-byte p2, p0, p1

    return-void
.end method

.method private static hex([B)Ljava/lang/String;
    .locals 5

    .line 53
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    aget-byte v3, p0, v2

    and-int/lit16 v3, v3, 0xff

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "%02x"

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private itemName(I)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 108
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->row(I)[B

    move-result-object p1

    const/16 v0, 0x8

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->word([BI)J

    move-result-wide v0

    const/16 p1, 0x14

    invoke-direct {p0, v0, v1, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->read(JI)[B

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1, p1}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonText;->text([BII)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    const-string p1, ""

    :cond_0
    return-object p1
.end method

.method private maxHp(II)I
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 68
    int-to-long v0, p1

    const-wide/16 v2, 0x70

    mul-long/2addr v0, v2

    const-wide/32 v2, 0x9bd18dc

    add-long/2addr v0, v2

    const-wide/16 v2, 0x29

    add-long/2addr v0, v2

    const/4 p1, 0x1

    invoke-direct {p0, v0, v1, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->read(JI)[B

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->u([BI)I

    move-result p1

    .line 69
    mul-int/2addr p2, p1

    mul-int/lit8 p2, p2, 0x28

    div-int/lit8 p2, p2, 0x64

    add-int/2addr p1, p2

    const p2, 0xffff

    and-int/2addr p1, p2

    return p1
.end method

.method private member(I)Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Change;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 106
    if-ltz p1, :cond_1

    const/16 v0, 0x9

    if-ge p1, v0, :cond_1

    const/16 v0, 0x24

    mul-int/2addr p1, v0

    int-to-long v1, p1

    const-wide/32 v3, 0x203b788

    add-long/2addr v1, v3

    invoke-direct {p0, v1, v2, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->change(JI)Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Change;

    move-result-object p1

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Change;->after:[B

    const/4 v1, 0x4

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->half([BI)I

    move-result v0

    and-int/lit16 v0, v0, 0x1ff

    if-eqz v0, :cond_0

    return-object p1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "The party changed."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Choose a Pokemon."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private name(Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Change;)Ljava/lang/String;
    .locals 2

    .line 107
    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Change;->before:[B

    const/16 v0, 0x12

    const/16 v1, 0xa

    invoke-static {p1, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonText;->text([BII)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    const-string p1, ""

    :cond_0
    return-object p1
.end method

.method private pocket(I)[B
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 90
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->row(I)[B

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->u([BI)I

    move-result p1

    const/4 v0, 0x4

    if-gt p1, v0, :cond_0

    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->OFFSET:[I

    aget v1, v1, p1

    int-to-long v1, v1

    const-wide/32 v3, 0x203b9c8

    add-long/2addr v1, v3

    sget-object v3, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->CAPACITY:[I

    aget p1, v3, p1

    mul-int/2addr p1, v0

    invoke-direct {p0, v1, v2, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->change(JI)Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Change;

    move-result-object p1

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Change;->after:[B

    return-object p1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Unknown item."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private quantity(I)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 92
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->pocket(I)[B

    move-result-object v0

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->slot([BI)I

    move-result p1

    if-gez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    add-int/lit8 p1, p1, 0x2

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->half([BI)I

    move-result p1

    :goto_0
    return p1
.end method

.method private read(JI)[B
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 48
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->memory:Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Memory;

    invoke-interface {v0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Memory;->read(JI)[B

    move-result-object p1

    if-eqz p1, :cond_0

    array-length p2, p1

    if-ne p2, p3, :cond_0

    return-object p1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Waiting for game RAM."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private remove(II)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 94
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->pocket(I)[B

    move-result-object v0

    invoke-static {v0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->slot([BI)I

    move-result p1

    .line 95
    if-ltz p1, :cond_1

    const/4 v1, 0x1

    if-lt p2, v1, :cond_1

    add-int/lit8 v1, p1, 0x2

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->half([BI)I

    move-result v2

    if-gt p2, v2, :cond_1

    .line 96
    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->half([BI)I

    move-result v2

    sub-int/2addr v2, p2

    invoke-static {v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->half([BII)V

    .line 97
    if-nez v2, :cond_0

    add-int/lit8 p2, p1, 0x4

    array-length v1, v0

    sub-int/2addr v1, p1

    add-int/lit8 v1, v1, -0x4

    invoke-static {v0, p2, v0, p1, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length p1, v0

    add-int/lit8 p1, p1, -0x4

    const/4 p2, 0x0

    invoke-static {v0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->half([BII)V

    array-length p1, v0

    add-int/lit8 p1, p1, -0x2

    invoke-static {v0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->half([BII)V

    .line 98
    :cond_0
    return-void

    .line 95
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "The Bag changed."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private row(I)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 83
    const/4 v0, 0x1

    if-lt p1, v0, :cond_0

    const/16 v0, 0x84

    if-gt p1, v0, :cond_0

    int-to-long v0, p1

    const-wide/16 v2, 0x44

    mul-long/2addr v0, v2

    const-wide/32 v2, 0x9bc6dd0

    add-long/2addr v0, v2

    const/16 p1, 0x44

    invoke-direct {p0, v0, v1, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->read(JI)[B

    move-result-object p1

    return-object p1

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Unknown item."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static slot([BI)I
    .locals 2

    .line 91
    const/4 v0, 0x0

    :goto_0
    array-length v1, p0

    if-ge v0, v1, :cond_1

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->half([BI)I

    move-result v1

    if-ne v1, p1, :cond_0

    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x4

    goto :goto_0

    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method private static u([BI)I
    .locals 0

    .line 49
    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    return p0
.end method

.method private static word([BI)J
    .locals 4

    .line 51
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->half([BI)I

    move-result v0

    int-to-long v0, v0

    const-wide/32 v2, 0xffff

    and-long/2addr v0, v2

    add-int/lit8 p1, p1, 0x2

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->half([BI)I

    move-result p0

    int-to-long p0, p0

    const/16 v2, 0x10

    shl-long/2addr p0, v2

    or-long/2addr p0, v0

    return-wide p0
.end method


# virtual methods
.method public declared-synchronized apply(Ljava/lang/String;III)Ljava/lang/String;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    monitor-enter p0

    .line 119
    :try_start_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->changes:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->guard()V

    .line 120
    const-string v0, "toss"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0, p2, p4}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->remove(II)V

    const-string p1, ""

    goto/16 :goto_7

    .line 121
    :cond_0
    const-string p4, "register"

    invoke-virtual {p1, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    const/4 v0, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz p4, :cond_2

    .line 122
    invoke-direct {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->row(I)[B

    move-result-object p1

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->u([BI)I

    move-result p1

    and-int/2addr p1, v0

    if-eqz p1, :cond_1

    invoke-direct {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->quantity(I)I

    move-result p1

    if-lt p1, v2, :cond_1

    .line 123
    const-wide/32 p3, 0x203c102

    invoke-direct {p0, p3, p4, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->change(JI)Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Change;

    move-result-object p1

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Change;->after:[B

    invoke-static {p1, v1, p2}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->half([BII)V

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->itemName(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " was registered to "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto/16 :goto_7

    .line 122
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "This item can\'t be registered."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 125
    :cond_2
    const-string p4, "give"

    invoke-virtual {p1, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_6

    .line 126
    invoke-direct {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->row(I)[B

    move-result-object p1

    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->u([BI)I

    move-result p1

    const/4 p4, 0x3

    if-eq p1, p4, :cond_5

    invoke-direct {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->quantity(I)I

    move-result p1

    if-lt p1, v2, :cond_5

    .line 127
    invoke-direct {p0, p3}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->member(I)Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Change;

    move-result-object p1

    iget-object p3, p1, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Change;->after:[B

    const/16 p4, 0xc

    invoke-static {p3, p4}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->half([BI)I

    move-result p3

    .line 128
    if-eqz p3, :cond_3

    invoke-direct {p0, p3}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->add(I)V

    .line 129
    :cond_3
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Change;->after:[B

    invoke-static {v0, p4, p2}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->half([BII)V

    invoke-direct {p0, p2, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->remove(II)V

    .line 130
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->name(Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Change;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p4, " was given the\n"

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-direct {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->itemName(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " to hold"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    if-eqz p3, :cond_4

    const-string p2, " instead."

    goto :goto_0

    :cond_4
    const-string p2, "."

    :goto_0
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 131
    goto/16 :goto_7

    .line 126
    :cond_5
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "This item can\'t be given."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 132
    :cond_6
    const-string p4, "use"

    invoke-virtual {p1, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_f

    .line 133
    invoke-direct {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->row(I)[B

    move-result-object p1

    const/16 p4, 0x34

    invoke-static {p1, p4}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->word([BI)J

    move-result-wide v3

    .line 134
    const-wide/32 v5, 0x9238fb1

    cmp-long p4, v3, v5

    if-eqz p4, :cond_8

    const-wide/32 v5, 0x9239019

    cmp-long v3, v3, v5

    if-nez v3, :cond_7

    goto :goto_1

    :cond_7
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Use this item in the game."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 135
    :cond_8
    :goto_1
    invoke-direct {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->quantity(I)I

    move-result v3

    if-lt v3, v2, :cond_e

    .line 136
    invoke-direct {p0, p3}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->member(I)Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Change;

    move-result-object p3

    iget-object v3, p3, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Change;->after:[B

    const/4 v4, 0x4

    invoke-static {v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->half([BI)I

    move-result v3

    and-int/lit16 v3, v3, 0x1ff

    iget-object v4, p3, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Change;->after:[B

    const/4 v5, 0x6

    invoke-static {v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->half([BI)I

    move-result v4

    iget-object v6, p3, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Change;->after:[B

    const/16 v7, 0xe

    invoke-static {v6, v7}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->u([BI)I

    move-result v6

    invoke-direct {p0, v3, v6}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->maxHp(II)I

    move-result v3

    .line 137
    if-nez p4, :cond_9

    if-eqz v4, :cond_a

    if-eq v4, v3, :cond_a

    goto :goto_2

    :cond_9
    if-nez v4, :cond_a

    :goto_2
    move p4, v2

    goto :goto_3

    :cond_a
    move p4, v1

    .line 138
    :goto_3
    if-nez p4, :cond_b

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0, p3}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->name(Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Change;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " would not benefit."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    .line 139
    :cond_b
    :try_start_1
    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->u([BI)I

    move-result p1

    .line 140
    const-wide/32 v6, 0x9bc3a24

    :goto_4
    invoke-direct {p0, v6, v7, v0}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->read(JI)[B

    move-result-object p4

    invoke-static {p4, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->half([BI)I

    move-result p4

    if-nez p4, :cond_c

    :goto_5
    goto :goto_6

    :cond_c
    if-ne p4, p2, :cond_d

    mul-int/2addr p1, v3

    div-int/lit8 p1, p1, 0x64

    goto :goto_5

    .line 141
    :goto_6
    iget-object p4, p3, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Change;->after:[B

    add-int/2addr v4, p1

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {p4, v5, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->half([BII)V

    invoke-direct {p0, p2, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->remove(II)V

    .line 142
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0, p3}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->name(Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Change;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " restored some of its HP."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 143
    nop

    .line 145
    :goto_7
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->commit()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object p1

    .line 140
    :cond_d
    const-wide/16 v8, 0x2

    add-long/2addr v6, v8

    goto :goto_4

    .line 135
    :cond_e
    :try_start_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "The Bag changed."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 144
    :cond_f
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "This action is unavailable."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 118
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public close()V
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->memory:Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Memory;

    invoke-interface {v0}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Memory;->close()V

    return-void
.end method

.method public party()Ljava/util/List;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Member;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 72
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->cartridge()V

    .line 73
    const-wide/32 v0, 0x203b788

    const/16 v2, 0x144

    invoke-direct {p0, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->read(JI)[B

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 74
    const/4 v2, 0x0

    :goto_0
    const/16 v3, 0x9

    if-ge v2, v3, :cond_2

    .line 75
    mul-int/lit8 v3, v2, 0x24

    add-int/lit8 v4, v3, 0x4

    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->half([BI)I

    move-result v4

    and-int/lit16 v5, v4, 0x1ff

    if-nez v5, :cond_0

    goto :goto_2

    .line 76
    :cond_0
    add-int/lit8 v4, v3, 0x12

    const/16 v6, 0xa

    invoke-static {v0, v4, v6}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonText;->text([BII)Ljava/lang/String;

    move-result-object v4

    add-int/lit8 v6, v3, 0xe

    invoke-static {v0, v6}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->u([BI)I

    move-result v6

    .line 77
    new-instance v11, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Member;

    add-int/lit8 v7, v3, 0x6

    invoke-static {v0, v7}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->half([BI)I

    move-result v7

    invoke-direct {p0, v5, v6}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->maxHp(II)I

    move-result v8

    add-int/lit8 v3, v3, 0xc

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->half([BI)I

    move-result v9

    if-nez v4, :cond_1

    const-string v3, ""

    move-object v10, v3

    goto :goto_1

    :cond_1
    move-object v10, v4

    :goto_1
    move-object v3, v11

    move v4, v2

    invoke-direct/range {v3 .. v10}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Member;-><init>(IIIIIILjava/lang/String;)V

    invoke-interface {v1, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 74
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 79
    :cond_2
    return-object v1
.end method

.method public registered()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 81
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->cartridge()V

    const-wide/32 v0, 0x203c102

    const/4 v2, 0x2

    invoke-direct {p0, v0, v1, v2}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->read(JI)[B

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->half([BI)I

    move-result v0

    return v0
.end method

.method public declared-synchronized rename(ILjava/lang/String;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    monitor-enter p0

    .line 111
    const/16 v0, 0xa

    :try_start_0
    invoke-static {p2, v0}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonText;->encode(Ljava/lang/String;I)[B

    move-result-object v0

    .line 112
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->changes:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->guard()V

    .line 113
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->member(I)Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Change;

    move-result-object p1

    .line 114
    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions$Change;->after:[B

    array-length v1, v0

    const/4 v2, 0x0

    const/16 v3, 0x12

    invoke-static {v0, v2, p1, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 115
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/CrownRamActions;->commit()V

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " was nicknamed."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object p1

    .line 110
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
