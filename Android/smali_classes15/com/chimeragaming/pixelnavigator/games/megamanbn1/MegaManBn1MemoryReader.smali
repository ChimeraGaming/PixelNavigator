.class public final Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1MemoryReader;
.super Ljava/lang/Object;
.source "MegaManBn1MemoryReader.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1MemoryReader$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000:\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0010\u0005\n\u0000\n\u0002\u0010\u0012\n\u0002\u0008\u0003\n\u0002\u0010\t\n\u0002\u0008\u0002\u0018\u0000 \u00142\u00020\u0001:\u0001\u0014B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\r\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u00a2\u0006\u0002\u0010\u0008J\u0008\u0010\t\u001a\u0004\u0018\u00010\nJ\u000c\u0010\u000b\u001a\u00020\u000c*\u00020\rH\u0002J\u0014\u0010\u000e\u001a\u00020\u000c*\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u000cH\u0002J\u0014\u0010\u0011\u001a\u00020\u000c*\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u000cH\u0002J\u0014\u0010\u0012\u001a\u00020\u0013*\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u000cH\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0015"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1MemoryReader;",
        "",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V",
        "headerMatches",
        "",
        "()Ljava/lang/Boolean;",
        "read",
        "Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveState;",
        "u8",
        "",
        "",
        "u16",
        "",
        "offset",
        "s32",
        "u32",
        "",
        "Companion",
        "app_debug"
    }
    k = 0x1
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field private static final Companion:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1MemoryReader$Companion;

.field public static final ENTITY_ACTIVE:I = 0x1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final OVERWORLD_STATE:I = 0x8
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final PLAYER:J = 0x20063f0L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final PLAYER_POSITION:I = 0x24
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final PLAYER_SIZE:I = 0x48
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final PLAYER_TAG:I = 0x80
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final ROM_HEADER:J = 0x80000a0L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final WORLD:J = 0x2000210L
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final WORLD_MAP_ID:I = 0x4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final WORLD_PLAYER_POINTER:I = 0x28
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final WORLD_SIZE:I = 0x50
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final WORLD_STATE:I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field


# instance fields
.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1MemoryReader$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1MemoryReader$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1MemoryReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1MemoryReader$Companion;

    return-void
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V
    .locals 1
    .param p1, "client"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-string v0, "client"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1MemoryReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    return-void
.end method

.method private final s32([BI)I
    .locals 2
    .param p1, "$this$s32"    # [B
    .param p2, "offset"    # I

    .line 44
    invoke-direct {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1MemoryReader;->u16([BI)I

    move-result v0

    add-int/lit8 v1, p2, 0x2

    invoke-direct {p0, p1, v1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1MemoryReader;->u16([BI)I

    move-result v1

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    return v0
.end method

.method private final u16([BI)I
    .locals 2
    .param p1, "$this$u16"    # [B
    .param p2, "offset"    # I

    .line 42
    aget-byte v0, p1, p2

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1MemoryReader;->u8(B)I

    move-result v0

    add-int/lit8 v1, p2, 0x1

    aget-byte v1, p1, v1

    invoke-direct {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1MemoryReader;->u8(B)I

    move-result v1

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    return v0
.end method

.method private final u32([BI)J
    .locals 4
    .param p1, "$this$u32"    # [B
    .param p2, "offset"    # I

    .line 45
    invoke-direct {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1MemoryReader;->s32([BI)I

    move-result v0

    int-to-long v0, v0

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    return-wide v0
.end method

.method private final u8(B)I
    .locals 1
    .param p1, "$this$u8"    # B

    .line 41
    and-int/lit16 v0, p1, 0xff

    return v0
.end method


# virtual methods
.method public final headerMatches()Ljava/lang/Boolean;
    .locals 8

    .line 17
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1MemoryReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v1, 0x80000a0

    const/16 v3, 0x1e

    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 18
    .local v0, "header":[B
    :cond_0
    const/4 v1, 0x0

    const/16 v2, 0xc

    invoke-static {v0, v1, v2}, Lkotlin/collections/ArraysKt;->copyOfRange([BII)[B

    move-result-object v3

    sget-object v4, Lkotlin/text/Charsets;->US_ASCII:Ljava/nio/charset/Charset;

    new-instance v5, Ljava/lang/String;

    invoke-direct {v5, v3, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const/4 v3, 0x2

    new-array v3, v3, [C

    fill-array-data v3, :array_0

    invoke-static {v5, v3}, Lkotlin/text/StringsKt;->trimEnd(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object v3

    .line 19
    .local v3, "title":Ljava/lang/String;
    const/16 v4, 0x10

    invoke-static {v0, v2, v4}, Lkotlin/collections/ArraysKt;->copyOfRange([BII)[B

    move-result-object v2

    sget-object v5, Lkotlin/text/Charsets;->US_ASCII:Ljava/nio/charset/Charset;

    new-instance v6, Ljava/lang/String;

    invoke-direct {v6, v2, v5}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    move-object v2, v6

    .line 20
    .local v2, "code":Ljava/lang/String;
    const/16 v5, 0x12

    invoke-static {v0, v4, v5}, Lkotlin/collections/ArraysKt;->copyOfRange([BII)[B

    move-result-object v4

    sget-object v6, Lkotlin/text/Charsets;->US_ASCII:Ljava/nio/charset/Charset;

    new-instance v7, Ljava/lang/String;

    invoke-direct {v7, v4, v6}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    move-object v4, v7

    .line 21
    .local v4, "maker":Ljava/lang/String;
    const-string v6, "MEGAMAN_BN"

    invoke-static {v3, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    const-string v6, "AREE"

    invoke-static {v2, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    const-string v6, "08"

    invoke-static {v4, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 22
    aget-byte v5, v0, v5

    invoke-direct {p0, v5}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1MemoryReader;->u8(B)I

    move-result v5

    const/16 v6, 0x96

    if-ne v5, v6, :cond_1

    const/16 v5, 0x1c

    aget-byte v5, v0, v5

    invoke-direct {p0, v5}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1MemoryReader;->u8(B)I

    move-result v5

    if-nez v5, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    nop

    :goto_0
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    .line 21
    return-object v1

    nop

    :array_0
    .array-data 2
        0x0s
        0x20s
    .end array-data
.end method

.method public final read()Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveState;
    .locals 1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1MemoryReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1Sprites;->readState(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/megamanbn1/MegaManBn1LiveState;
    return-object v0
.end method
