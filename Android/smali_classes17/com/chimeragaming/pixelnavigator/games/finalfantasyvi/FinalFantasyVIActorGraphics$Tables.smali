.class final Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Tables;
.super Ljava/lang/Object;
.source "FinalFantasyVIActorGraphics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Tables"
.end annotation


# static fields
.field private static final RANGES:[[I


# instance fields
.field private final data:[[B


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 156
    const v0, 0x2d398

    const/16 v1, 0x80

    filled-new-array {v0, v1}, [I

    move-result-object v2

    const v0, 0x2d418

    filled-new-array {v0, v1}, [I

    move-result-object v3

    const v0, 0x4e66f1    # 7.200097E-39f

    const/16 v4, 0x10

    filled-new-array {v0, v4}, [I

    move-result-object v4

    const v0, 0x4e6701

    const/16 v5, 0xc

    filled-new-array {v0, v5}, [I

    move-result-object v5

    const v0, 0x4e674a

    const/16 v6, 0x30

    filled-new-array {v0, v6}, [I

    move-result-object v6

    const v0, 0x4e677a

    filled-new-array {v0, v1}, [I

    move-result-object v7

    filled-new-array/range {v2 .. v7}, [[I

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Tables;->RANGES:[[I

    return-void
.end method

.method constructor <init>([B)V
    .locals 7

    .line 158
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 157
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Tables;->RANGES:[[I

    array-length v0, v0

    new-array v0, v0, [[B

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Tables;->data:[[B

    .line 159
    if-eqz p1, :cond_3

    array-length v0, p1

    const/16 v1, 0x208

    if-ne v0, v1, :cond_3

    const/4 v0, 0x0

    aget-byte v1, p1, v0

    const/16 v2, 0x46

    if-ne v1, v2, :cond_3

    const/4 v1, 0x1

    aget-byte v3, p1, v1

    if-ne v3, v2, :cond_3

    const/4 v2, 0x2

    aget-byte v2, p1, v2

    const/16 v3, 0x36

    if-ne v2, v3, :cond_3

    const/4 v2, 0x3

    aget-byte v2, p1, v2

    const/16 v3, 0x41

    if-ne v2, v3, :cond_3

    const/4 v2, 0x4

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Tables;->word([BI)I

    move-result v2

    if-ne v2, v1, :cond_3

    const/16 v2, 0x8

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Tables;->word([BI)I

    move-result v2

    const/4 v3, 0x6

    if-ne v2, v3, :cond_3

    .line 160
    nop

    .line 161
    const/16 v2, 0xc

    move v3, v0

    :goto_0
    sget-object v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Tables;->RANGES:[[I

    array-length v4, v4

    if-ge v3, v4, :cond_1

    .line 162
    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Tables;->word([BI)I

    move-result v4

    add-int/lit8 v5, v2, 0x4

    invoke-static {p1, v5}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Tables;->word([BI)I

    move-result v5

    add-int/lit8 v2, v2, 0x8

    .line 163
    sget-object v6, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Tables;->RANGES:[[I

    aget-object v6, v6, v3

    aget v6, v6, v0

    if-ne v4, v6, :cond_0

    sget-object v4, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Tables;->RANGES:[[I

    aget-object v4, v4, v3

    aget v4, v4, v1

    if-ne v5, v4, :cond_0

    array-length v4, p1

    sub-int/2addr v4, v2

    if-gt v5, v4, :cond_0

    .line 164
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Tables;->data:[[B

    add-int/2addr v5, v2

    invoke-static {p1, v2, v5}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v2

    aput-object v2, v4, v3

    .line 161
    add-int/lit8 v3, v3, 0x1

    move v2, v5

    goto :goto_0

    .line 163
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1

    .line 166
    :cond_1
    array-length p1, p1

    if-ne v2, p1, :cond_2

    .line 167
    return-void

    .line 166
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1

    .line 159
    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method private static word([BI)I
    .locals 1

    .line 170
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->access$000([BI)I

    move-result v0

    add-int/lit8 p1, p1, 0x2

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics;->access$000([BI)I

    move-result p0

    shl-int/lit8 p0, p0, 0x10

    or-int/2addr p0, v0

    return p0
.end method


# virtual methods
.method byteAt(I)I
    .locals 4

    .line 168
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Tables;->RANGES:[[I

    array-length v2, v2

    if-ge v1, v2, :cond_1

    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Tables;->RANGES:[[I

    aget-object v2, v2, v1

    aget v2, v2, v0

    if-lt p1, v2, :cond_0

    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Tables;->RANGES:[[I

    aget-object v2, v2, v1

    aget v2, v2, v0

    sub-int v2, p1, v2

    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Tables;->data:[[B

    aget-object v3, v3, v1

    array-length v3, v3

    if-ge v2, v3, :cond_0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Tables;->data:[[B

    aget-object v2, v2, v1

    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Tables;->RANGES:[[I

    aget-object v1, v3, v1

    aget v0, v1, v0

    sub-int/2addr p1, v0

    aget-byte p1, v2, p1

    and-int/lit16 p1, p1, 0xff

    return p1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method half(I)I
    .locals 1

    .line 169
    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Tables;->byteAt(I)I

    move-result v0

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyvi/FinalFantasyVIActorGraphics$Tables;->byteAt(I)I

    move-result p1

    shl-int/lit8 p1, p1, 0x8

    or-int/2addr p1, v0

    return p1
.end method
