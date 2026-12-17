.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMemoryReader;
.super Ljava/lang/Object;
.source "BreathOfFireIVMemoryReader.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMemoryReader$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nBreathOfFireIVMemoryReader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 BreathOfFireIVMemoryReader.kt\ncom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMemoryReader\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,251:1\n1#2:252\n1755#3,3:253\n1755#3,3:256\n*S KotlinDebug\n*F\n+ 1 BreathOfFireIVMemoryReader.kt\ncom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMemoryReader\n*L\n128#1:253,3\n142#1:256,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000>\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u0012\n\u0002\u0008\u0004\u0018\u0000 \u00182\u00020\u0001:\u0001\u0018B\u0011\u0012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\r\u0010\u0006\u001a\u0004\u0018\u00010\u0007\u00a2\u0006\u0002\u0010\u0008J\u0008\u0010\t\u001a\u0004\u0018\u00010\nJ\r\u0010\u000b\u001a\u0004\u0018\u00010\u0007\u00a2\u0006\u0002\u0010\u0008J\u0008\u0010\u000c\u001a\u0004\u0018\u00010\rJ\u0017\u0010\u000e\u001a\u0004\u0018\u00010\u000f2\u0006\u0010\u0010\u001a\u00020\u0011H\u0000\u00a2\u0006\u0002\u0008\u0012J\u0018\u0010\u0013\u001a\u00020\u00112\u0006\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u0011H\u0002J\u0018\u0010\u0017\u001a\u00020\u00112\u0006\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u0011H\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0019"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMemoryReader;",
        "",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V",
        "worldMapActive",
        "",
        "()Ljava/lang/Boolean;",
        "readWorldPosition",
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVWorldPosition;",
        "gameMatches",
        "readFrame",
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;",
        "decodeAreaKey",
        "",
        "areaId",
        "",
        "decodeAreaKey$app_debug",
        "u16",
        "bytes",
        "",
        "offset",
        "s32",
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
.field public static final ACTOR_ARRAY_ADDRESS:J = 0x116fb0L

.field public static final ACTOR_ARRAY_SIZE:I = 0x2f4

.field public static final ACTOR_CONTROL_OFFSET:I = 0x2

.field public static final ACTOR_COUNT:I = 0x3

.field public static final ACTOR_FACING_OFFSET:I = 0x4c

.field public static final ACTOR_FLAGS_OFFSET:I = 0x0

.field public static final ACTOR_IDENTITY_OFFSET:I = 0x1

.field public static final ACTOR_RELATIVE_DESCRIPTOR_OFFSET:I = 0x18

.field public static final ACTOR_SELECTOR_ADDRESS:J = 0x1172afL

.field public static final ACTOR_STRIDE:I = 0xfc

.field public static final ACTOR_X_OFFSET:I = 0xc

.field public static final ACTOR_Y_OFFSET:I = 0x10

.field public static final ACTOR_Z_OFFSET:I = 0x14

.field public static final CAMERA_ANGLE_ADDRESS:J = 0x11d792L

.field public static final Companion:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMemoryReader$Companion;

.field public static final FIELD_STATE_ADDRESS:J = 0x11c944L

.field public static final FIELD_STATE_SIZE:I = 0x4

.field private static final GAME_SIGNATURE:[B

.field private static final GAME_SIGNATURE_ADDRESS:J = 0x1395a0L

.field private static final MAX_POSITION_RAW:J = 0x20000000L

.field public static final NPC_ARRAY_ADDRESS:J = 0x1172b0L

.field public static final NPC_ARRAY_SIZE:I = 0x1900

.field public static final NPC_COUNT:I = 0x20

.field public static final NPC_FACING_OFFSET:I = 0x4c

.field public static final NPC_FLAGS_OFFSET:I = 0x0

.field public static final NPC_KIND_OFFSET:I = 0x4

.field public static final NPC_MODEL_ID_OFFSET:I = 0x54

.field public static final NPC_RELATIVE_DESCRIPTOR_OFFSET:I = 0x18

.field public static final NPC_STRIDE:I = 0xc8

.field public static final NPC_X_OFFSET:I = 0xc

.field public static final NPC_Y_OFFSET:I = 0x10

.field public static final NPC_Z_OFFSET:I = 0x14

.field private static final WORLD_MAP_SIGNATURE:[B

.field private static final WORLD_MAP_SIGNATURE_ADDRESS:J = 0x36200L

.field private static final WORLD_NODE_ADDRESS:J = 0x117084L

.field private static final WORLD_PLAYER_X_ADDRESS:J = 0x116fbeL

.field private static final WORLD_PLAYER_Y_ADDRESS:J = 0x116fc6L


# instance fields
.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMemoryReader$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMemoryReader$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMemoryReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMemoryReader$Companion;

    .line 237
    nop

    .line 238
    nop

    .line 239
    nop

    .line 238
    nop

    .line 239
    nop

    .line 238
    nop

    .line 239
    nop

    .line 238
    nop

    .line 239
    nop

    .line 238
    nop

    .line 239
    nop

    .line 238
    nop

    .line 239
    nop

    .line 238
    nop

    .line 239
    nop

    .line 238
    nop

    .line 239
    nop

    .line 238
    nop

    .line 240
    nop

    .line 238
    nop

    .line 240
    nop

    .line 238
    nop

    .line 240
    nop

    .line 238
    nop

    .line 240
    nop

    .line 238
    nop

    .line 240
    nop

    .line 238
    nop

    .line 240
    nop

    .line 238
    nop

    .line 240
    nop

    .line 238
    nop

    .line 240
    nop

    .line 238
    nop

    .line 241
    nop

    .line 238
    nop

    .line 241
    nop

    .line 238
    nop

    .line 241
    nop

    .line 238
    nop

    .line 241
    nop

    .line 238
    nop

    .line 241
    nop

    .line 238
    nop

    .line 241
    nop

    .line 238
    nop

    .line 241
    nop

    .line 238
    nop

    .line 241
    const/16 v0, 0x20

    new-array v1, v0, [B

    fill-array-data v1, :array_0

    .line 238
    nop

    .line 237
    sput-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMemoryReader;->GAME_SIGNATURE:[B

    .line 243
    nop

    .line 244
    nop

    .line 245
    nop

    .line 244
    nop

    .line 245
    nop

    .line 244
    nop

    .line 245
    nop

    .line 244
    nop

    .line 245
    nop

    .line 244
    nop

    .line 245
    nop

    .line 244
    nop

    .line 245
    nop

    .line 244
    nop

    .line 245
    nop

    .line 244
    nop

    .line 245
    nop

    .line 244
    nop

    .line 246
    nop

    .line 244
    nop

    .line 246
    nop

    .line 244
    nop

    .line 246
    nop

    .line 244
    nop

    .line 246
    nop

    .line 244
    nop

    .line 246
    nop

    .line 244
    nop

    .line 246
    nop

    .line 244
    nop

    .line 246
    nop

    .line 244
    nop

    .line 246
    nop

    .line 244
    nop

    .line 247
    nop

    .line 244
    nop

    .line 247
    nop

    .line 244
    nop

    .line 247
    nop

    .line 244
    nop

    .line 247
    nop

    .line 244
    nop

    .line 247
    nop

    .line 244
    nop

    .line 247
    nop

    .line 244
    nop

    .line 247
    nop

    .line 244
    nop

    .line 247
    new-array v0, v0, [B

    fill-array-data v0, :array_1

    .line 244
    nop

    .line 243
    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMemoryReader;->WORLD_MAP_SIGNATURE:[B

    return-void

    nop

    :array_0
    .array-data 1
        0x18t
        -0x80t
        0x2t
        0x3ct
        0x28t
        -0x3bt
        0x42t
        0x24t
        0x18t
        -0x80t
        0x3t
        0x3ct
        -0x8t
        0x1ft
        0x63t
        0x24t
        0x0t
        0x0t
        0x40t
        -0x54t
        0x4t
        0x0t
        0x42t
        0x24t
        0x2bt
        0x8t
        0x43t
        0x0t
        -0x4t
        -0x1t
        0x20t
        0x14t
    .end array-data

    :array_1
    .array-data 1
        0x0t
        0x0t
        0x42t
        -0x78t
        -0x7ct
        -0x70t
        -0x3at
        -0x68t
        -0x19t
        -0x64t
        0x8t
        -0x5ft
        0x29t
        -0x5bt
        0x4at
        -0x57t
        -0x74t
        -0x4ft
        -0x53t
        -0x4bt
        -0x11t
        -0x43t
        0x31t
        -0x3at
        0x52t
        -0x36t
        -0x6ct
        -0x2et
        0xbt
        0x29t
        0x63t
        -0x74t
    .end array-data
.end method

.method public constructor <init>()V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMemoryReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V
    .locals 1
    .param p1, "client"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-string v0, "client"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMemoryReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 45
    return-void
.end method

.method public synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 2

    .line 45
    const/4 p3, 0x1

    and-int/2addr p2, p3

    if-eqz p2, :cond_0

    .line 46
    new-instance p1, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 47
    sget-object p2, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;->ACHIEVEMENT_RAM:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;

    .line 46
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-direct {p1, v1, p2, p3, v0}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;-><init>(ILcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryAddressSpace;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 45
    :cond_0
    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMemoryReader;-><init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V

    .line 49
    return-void
.end method

.method private final s32([BI)I
    .locals 2
    .param p1, "bytes"    # [B
    .param p2, "offset"    # I

    .line 195
    aget-byte v0, p1, p2

    and-int/lit16 v0, v0, 0xff

    .line 196
    add-int/lit8 v1, p2, 0x1

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    .line 195
    or-int/2addr v0, v1

    .line 197
    add-int/lit8 v1, p2, 0x2

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    .line 195
    or-int/2addr v0, v1

    .line 198
    add-int/lit8 v1, p2, 0x3

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x18

    .line 195
    or-int/2addr v0, v1

    .line 198
    return v0
.end method

.method private final u16([BI)I
    .locals 2
    .param p1, "bytes"    # [B
    .param p2, "offset"    # I

    .line 192
    aget-byte v0, p1, p2

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p2, 0x1

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    return v0
.end method


# virtual methods
.method public final decodeAreaKey$app_debug(I)Ljava/lang/String;
    .locals 8
    .param p1, "areaId"    # I

    .line 172
    const v0, 0xff00

    and-int/2addr v0, p1

    const-string v1, "M"

    const-string v2, "E"

    const-string v3, "D"

    const/4 v4, 0x0

    sparse-switch v0, :sswitch_data_0

    .line 177
    return-object v4

    .line 175
    :sswitch_0
    move-object v0, v1

    goto :goto_0

    .line 174
    :sswitch_1
    move-object v0, v2

    goto :goto_0

    .line 173
    :sswitch_2
    move-object v0, v3

    goto :goto_0

    .line 176
    :sswitch_3
    const-string v0, "S"

    .line 172
    :goto_0
    nop

    .line 179
    .local v0, "family":Ljava/lang/String;
    and-int/lit16 v5, p1, 0xff

    .line 180
    .local v5, "number":I
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v6

    sparse-switch v6, :sswitch_data_1

    :goto_1
    goto :goto_2

    :sswitch_4
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 183
    :cond_0
    const/16 v1, 0x37

    goto :goto_3

    .line 180
    :sswitch_5
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_1

    .line 182
    :cond_1
    const/16 v1, 0x50

    goto :goto_3

    .line 180
    :sswitch_6
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_1

    .line 181
    :cond_2
    const/16 v1, 0xaf

    goto :goto_3

    .line 184
    :goto_2
    const/16 v1, 0x3c

    .line 180
    :goto_3
    nop

    .line 186
    .local v1, "maximum":I
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    .line 252
    .local v3, "it":I
    const/4 v6, 0x0

    .line 186
    .local v6, "$i$a$-takeIf-BreathOfFireIVMemoryReader$decodeAreaKey$1":I
    if-gt v3, v1, :cond_3

    const/4 v7, 0x1

    goto :goto_4

    :cond_3
    const/4 v7, 0x0

    .end local v3    # "it":I
    .end local v6    # "$i$a$-takeIf-BreathOfFireIVMemoryReader$decodeAreaKey$1":I
    :goto_4
    if-eqz v7, :cond_4

    goto :goto_5

    :cond_4
    move-object v2, v4

    :goto_5
    if-eqz v2, :cond_5

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    .local v2, "it":I
    const/4 v3, 0x0

    .line 187
    .local v3, "$i$a$-let-BreathOfFireIVMemoryReader$decodeAreaKey$2":I
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x3

    const/16 v7, 0x30

    invoke-static {v4, v6, v7}, Lkotlin/text/StringsKt;->padStart(Ljava/lang/String;IC)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 186
    .end local v2    # "it":I
    .end local v3    # "$i$a$-let-BreathOfFireIVMemoryReader$decodeAreaKey$2":I
    nop

    :cond_5
    return-object v4

    nop

    :sswitch_data_0
    .sparse-switch
        0x200 -> :sswitch_3
        0x400 -> :sswitch_2
        0x800 -> :sswitch_1
        0x1000 -> :sswitch_0
    .end sparse-switch

    :sswitch_data_1
    .sparse-switch
        0x44 -> :sswitch_6
        0x45 -> :sswitch_5
        0x4d -> :sswitch_4
    .end sparse-switch
.end method

.method public final gameMatches()Ljava/lang/Boolean;
    .locals 4

    .line 80
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMemoryReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMemoryReader;->GAME_SIGNATURE:[B

    array-length v1, v1

    const-wide/32 v2, 0x1395a0

    invoke-virtual {v0, v2, v3, v1}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 81
    .local v0, "bytes":[B
    :cond_0
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMemoryReader;->GAME_SIGNATURE:[B

    invoke-static {v0, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1
.end method

.method public final readFrame()Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;
    .locals 42

    .line 89
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMemoryReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 91
    const/4 v2, 0x5

    new-array v2, v2, [Lkotlin/Pair;

    const-wide/32 v3, 0x11c944

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const/4 v4, 0x4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v3, v5}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    const/4 v6, 0x0

    aput-object v5, v2, v6

    .line 92
    const-wide/32 v7, 0x116fb0

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    const/16 v7, 0x2f4

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v5, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v8

    const/4 v9, 0x1

    aput-object v8, v2, v9

    .line 91
    nop

    .line 93
    const-wide/32 v10, 0x1172af

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v8, v10}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v10

    const/4 v11, 0x2

    aput-object v10, v2, v11

    .line 91
    nop

    .line 94
    const-wide/32 v12, 0x11d792

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-static {v10, v12}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v12

    const/4 v13, 0x3

    aput-object v12, v2, v13

    .line 91
    nop

    .line 95
    const-wide/32 v14, 0x1172b0

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    const/16 v14, 0x1900

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-static {v12, v15}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v15

    aput-object v15, v2, v4

    .line 91
    nop

    .line 90
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    .line 97
    nop

    .line 89
    const-wide/16 v14, 0xfa

    invoke-virtual {v1, v2, v14, v15}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->readBatch(Ljava/util/List;J)Ljava/util/Map;

    move-result-object v1

    .line 99
    .local v1, "reads":Ljava/util/Map;
    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    const/4 v3, 0x0

    if-eqz v2, :cond_24

    move-object v14, v2

    .line 252
    .local v14, "it":[B
    const/4 v15, 0x0

    .line 99
    .local v15, "$i$a$-takeIf-BreathOfFireIVMemoryReader$readFrame$field$1":I
    array-length v9, v14

    if-ne v9, v4, :cond_0

    const/4 v4, 0x1

    goto :goto_0

    :cond_0
    move v4, v6

    .end local v14    # "it":[B
    .end local v15    # "$i$a$-takeIf-BreathOfFireIVMemoryReader$readFrame$field$1":I
    :goto_0
    if-eqz v4, :cond_1

    goto :goto_1

    :cond_1
    move-object v2, v3

    :goto_1
    if-nez v2, :cond_2

    move-object/from16 v27, v1

    move-object v1, v3

    goto/16 :goto_18

    .line 100
    .local v2, "field":[B
    :cond_2
    invoke-interface {v1, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    if-eqz v4, :cond_23

    move-object v5, v4

    .line 252
    .local v5, "it":[B
    const/4 v9, 0x0

    .line 100
    .local v9, "$i$a$-takeIf-BreathOfFireIVMemoryReader$readFrame$actors$1":I
    array-length v14, v5

    if-ne v14, v7, :cond_3

    const/4 v5, 0x1

    goto :goto_2

    :cond_3
    move v5, v6

    .end local v5    # "it":[B
    .end local v9    # "$i$a$-takeIf-BreathOfFireIVMemoryReader$readFrame$actors$1":I
    :goto_2
    if-eqz v5, :cond_4

    goto :goto_3

    :cond_4
    move-object v4, v3

    :goto_3
    if-nez v4, :cond_5

    move-object/from16 v27, v1

    move-object/from16 v29, v2

    move-object v1, v3

    goto/16 :goto_17

    .line 101
    .local v4, "actors":[B
    :cond_5
    nop

    .line 103
    nop

    .line 102
    nop

    .line 101
    invoke-interface {v1, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    .line 102
    if-eqz v5, :cond_22

    .line 101
    nop

    .line 102
    invoke-static {v5}, Lkotlin/collections/ArraysKt;->singleOrNull([B)Ljava/lang/Byte;

    move-result-object v5

    if-eqz v5, :cond_22

    .line 101
    invoke-virtual {v5}, Ljava/lang/Byte;->byteValue()B

    move-result v5

    .line 102
    nop

    .line 101
    nop

    .line 102
    and-int/lit16 v5, v5, 0xff

    .line 103
    nop

    .line 101
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 103
    move-object v7, v5

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    move-result v7

    .line 252
    .local v7, "it":I
    const/4 v8, 0x0

    .line 103
    .local v8, "$i$a$-takeIf-BreathOfFireIVMemoryReader$readFrame$selector$1":I
    if-ltz v7, :cond_6

    if-ge v7, v13, :cond_6

    const/4 v7, 0x1

    goto :goto_4

    :cond_6
    move v7, v6

    .end local v7    # "it":I
    .end local v8    # "$i$a$-takeIf-BreathOfFireIVMemoryReader$readFrame$selector$1":I
    :goto_4
    if-eqz v7, :cond_7

    goto :goto_5

    :cond_7
    move-object v5, v3

    .line 101
    :goto_5
    if-eqz v5, :cond_21

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 104
    .local v5, "selector":I
    nop

    .line 106
    nop

    .line 104
    invoke-interface {v1, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [B

    .line 105
    if-eqz v7, :cond_20

    .line 104
    nop

    .line 105
    move-object v8, v7

    .line 252
    .local v8, "it":[B
    const/4 v9, 0x0

    .line 105
    .local v9, "$i$a$-takeIf-BreathOfFireIVMemoryReader$readFrame$cameraAngle$1":I
    array-length v10, v8

    if-ne v10, v11, :cond_8

    const/4 v8, 0x1

    goto :goto_6

    :cond_8
    move v8, v6

    .end local v8    # "it":[B
    .end local v9    # "$i$a$-takeIf-BreathOfFireIVMemoryReader$readFrame$cameraAngle$1":I
    :goto_6
    if-eqz v8, :cond_9

    goto :goto_7

    :cond_9
    move-object v7, v3

    .line 106
    :goto_7
    if-eqz v7, :cond_1f

    .line 104
    nop

    .line 106
    nop

    .line 252
    .local v7, "it":[B
    const/4 v8, 0x0

    .line 106
    .local v8, "$i$a$-let-BreathOfFireIVMemoryReader$readFrame$cameraAngle$2":I
    invoke-direct {v0, v7, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMemoryReader;->u16([BI)I

    move-result v9

    and-int/lit16 v7, v9, 0xfff

    .line 104
    .end local v7    # "it":[B
    .end local v8    # "$i$a$-let-BreathOfFireIVMemoryReader$readFrame$cameraAngle$2":I
    move/from16 v23, v7

    .line 107
    .local v23, "cameraAngle":I
    invoke-interface {v1, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [B

    .line 108
    if-eqz v7, :cond_1e

    .line 107
    nop

    .line 108
    move-object v8, v7

    .line 252
    .local v8, "it":[B
    const/4 v9, 0x0

    .line 108
    .local v9, "$i$a$-takeIf-BreathOfFireIVMemoryReader$readFrame$npcActors$1":I
    array-length v10, v8

    const/16 v12, 0x1900

    if-ne v10, v12, :cond_a

    const/4 v8, 0x1

    goto :goto_8

    :cond_a
    move v8, v6

    .end local v8    # "it":[B
    .end local v9    # "$i$a$-takeIf-BreathOfFireIVMemoryReader$readFrame$npcActors$1":I
    :goto_8
    if-eqz v8, :cond_b

    goto :goto_9

    :cond_b
    move-object v7, v3

    .line 107
    :goto_9
    if-eqz v7, :cond_1d

    .line 110
    .local v7, "npcActors":[B
    invoke-direct {v0, v2, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMemoryReader;->u16([BI)I

    move-result v8

    .line 111
    .local v8, "areaId":I
    invoke-virtual {v0, v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMemoryReader;->decodeAreaKey$app_debug(I)Ljava/lang/String;

    move-result-object v19

    if-nez v19, :cond_c

    return-object v3

    .line 112
    .local v19, "areaKey":Ljava/lang/String;
    :cond_c
    invoke-direct {v0, v2, v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMemoryReader;->u16([BI)I

    move-result v9

    .line 113
    .local v9, "baseDescriptor":I
    if-ltz v9, :cond_d

    const/16 v10, 0x100

    if-ge v9, v10, :cond_d

    const/4 v10, 0x1

    goto :goto_a

    :cond_d
    move v10, v6

    :goto_a
    if-nez v10, :cond_e

    return-object v3

    .line 115
    :cond_e
    mul-int/lit16 v10, v5, 0xfc

    .line 116
    .local v10, "actor":I
    add-int/lit8 v12, v10, 0x0

    aget-byte v12, v4, v12

    and-int/lit16 v12, v12, 0xff

    .line 117
    .local v12, "flags":I
    add-int/lit8 v14, v10, 0x1

    aget-byte v14, v4, v14

    and-int/lit16 v14, v14, 0xff

    .line 118
    .local v14, "identity":I
    add-int/lit8 v15, v10, 0x2

    aget-byte v15, v4, v15

    and-int/lit16 v15, v15, 0xff

    .line 119
    .local v15, "directlyControlled":I
    and-int/lit8 v16, v12, 0x1

    if-eqz v16, :cond_1c

    if-ne v14, v5, :cond_1c

    const/4 v3, 0x1

    if-eq v15, v3, :cond_f

    move-object/from16 v27, v1

    move-object/from16 v29, v2

    move-object/from16 v30, v4

    move/from16 v31, v5

    move/from16 v28, v10

    move/from16 v40, v12

    move/from16 v41, v14

    goto/16 :goto_13

    .line 121
    :cond_f
    add-int/lit8 v3, v10, 0x18

    aget-byte v3, v4, v3

    and-int/lit16 v3, v3, 0xff

    .line 122
    .local v3, "relativeDescriptor":I
    new-instance v11, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;

    .line 123
    add-int/lit8 v6, v10, 0xc

    invoke-direct {v0, v4, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMemoryReader;->s32([BI)I

    move-result v6

    .line 124
    add-int/lit8 v13, v10, 0x10

    invoke-direct {v0, v4, v13}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMemoryReader;->s32([BI)I

    move-result v13

    .line 125
    move-object/from16 v27, v1

    .end local v1    # "reads":Ljava/util/Map;
    .local v27, "reads":Ljava/util/Map;
    add-int/lit8 v1, v10, 0x14

    invoke-direct {v0, v4, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMemoryReader;->s32([BI)I

    move-result v1

    .line 122
    invoke-direct {v11, v6, v13, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;-><init>(III)V

    move-object/from16 v24, v11

    .line 127
    .local v24, "position":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;
    add-int/lit8 v1, v10, 0x4c

    aget-byte v1, v4, v1

    and-int/lit8 v1, v1, 0x6

    .line 128
    .local v1, "playerFacing":I
    const/4 v6, 0x3

    new-array v11, v6, [Ljava/lang/Integer;

    invoke-virtual/range {v24 .. v24}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;->getXRaw()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v13, 0x0

    aput-object v6, v11, v13

    invoke-virtual/range {v24 .. v24}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;->getYRaw()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v13, 0x1

    aput-object v6, v11, v13

    invoke-virtual/range {v24 .. v24}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;->getZRaw()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v13, 0x2

    aput-object v6, v11, v13

    invoke-static {v11}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v6

    check-cast v6, Ljava/lang/Iterable;

    .local v6, "$this$any$iv":Ljava/lang/Iterable;
    const/4 v11, 0x0

    .line 253
    .local v11, "$i$f$any":I
    instance-of v13, v6, Ljava/util/Collection;

    const-wide/32 v25, 0x20000000

    if-eqz v13, :cond_10

    move-object v13, v6

    check-cast v13, Ljava/util/Collection;

    invoke-interface {v13}, Ljava/util/Collection;->isEmpty()Z

    move-result v13

    if-eqz v13, :cond_10

    move-object/from16 v29, v2

    move-object/from16 v30, v4

    move/from16 v31, v5

    const/4 v2, 0x0

    goto :goto_d

    .line 254
    :cond_10
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_b
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v22

    if-eqz v22, :cond_13

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v22

    .local v22, "element$iv":Ljava/lang/Object;
    move-object/from16 v28, v22

    check-cast v28, Ljava/lang/Number;

    move-object/from16 v29, v2

    .end local v2    # "field":[B
    .local v29, "field":[B
    invoke-virtual/range {v28 .. v28}, Ljava/lang/Number;->intValue()I

    move-result v2

    .local v2, "it":I
    const/16 v28, 0x0

    .line 129
    .local v28, "$i$a$-any-BreathOfFireIVMemoryReader$readFrame$1":I
    move-object/from16 v30, v4

    move/from16 v31, v5

    .end local v4    # "actors":[B
    .end local v5    # "selector":I
    .local v30, "actors":[B
    .local v31, "selector":I
    int-to-long v4, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->abs(J)J

    move-result-wide v4

    cmp-long v4, v4, v25

    if-lez v4, :cond_11

    const/4 v2, 0x1

    goto :goto_c

    :cond_11
    const/4 v2, 0x0

    .line 254
    .end local v2    # "it":I
    .end local v28    # "$i$a$-any-BreathOfFireIVMemoryReader$readFrame$1":I
    :goto_c
    if-eqz v2, :cond_12

    const/4 v2, 0x1

    goto :goto_d

    :cond_12
    move-object/from16 v2, v29

    move-object/from16 v4, v30

    move/from16 v5, v31

    goto :goto_b

    .line 255
    .end local v22    # "element$iv":Ljava/lang/Object;
    .end local v29    # "field":[B
    .end local v30    # "actors":[B
    .end local v31    # "selector":I
    .local v2, "field":[B
    .restart local v4    # "actors":[B
    .restart local v5    # "selector":I
    :cond_13
    move-object/from16 v29, v2

    move-object/from16 v30, v4

    move/from16 v31, v5

    .end local v2    # "field":[B
    .end local v4    # "actors":[B
    .end local v5    # "selector":I
    .restart local v29    # "field":[B
    .restart local v30    # "actors":[B
    .restart local v31    # "selector":I
    const/4 v2, 0x0

    .line 128
    .end local v6    # "$this$any$iv":Ljava/lang/Iterable;
    .end local v11    # "$i$f$any":I
    :goto_d
    if-eqz v2, :cond_14

    .line 131
    const/4 v2, 0x0

    return-object v2

    .line 132
    :cond_14
    invoke-static {}, Lkotlin/collections/CollectionsKt;->createListBuilder()Ljava/util/List;

    move-result-object v2

    move-object v4, v2

    .local v4, "$this$readFrame_u24lambda_u2413":Ljava/util/List;
    const/4 v5, 0x0

    .line 133
    .local v5, "$i$a$-buildList-BreathOfFireIVMemoryReader$readFrame$npcs$1":I
    const/4 v13, 0x0

    :goto_e
    const/16 v6, 0x20

    if-ge v13, v6, :cond_1b

    move v6, v13

    .local v6, "slot":I
    const/4 v11, 0x0

    .line 134
    .local v11, "$i$a$-repeat-BreathOfFireIVMemoryReader$readFrame$npcs$1$1":I
    move/from16 v16, v5

    .end local v5    # "$i$a$-buildList-BreathOfFireIVMemoryReader$readFrame$npcs$1":I
    .local v16, "$i$a$-buildList-BreathOfFireIVMemoryReader$readFrame$npcs$1":I
    mul-int/lit16 v5, v6, 0xc8

    .line 135
    .local v5, "offset":I
    add-int/lit8 v22, v5, 0x0

    move/from16 v28, v10

    .end local v10    # "actor":I
    .local v28, "actor":I
    aget-byte v10, v7, v22

    and-int/lit16 v10, v10, 0xff

    .line 136
    .local v10, "flags":I
    and-int/lit8 v22, v10, 0x1

    if-eqz v22, :cond_1a

    .line 137
    move/from16 v22, v10

    .end local v10    # "flags":I
    .local v22, "flags":I
    new-instance v10, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;

    .line 138
    move/from16 v39, v11

    .end local v11    # "$i$a$-repeat-BreathOfFireIVMemoryReader$readFrame$npcs$1$1":I
    .local v39, "$i$a$-repeat-BreathOfFireIVMemoryReader$readFrame$npcs$1$1":I
    add-int/lit8 v11, v5, 0xc

    invoke-direct {v0, v7, v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMemoryReader;->s32([BI)I

    move-result v11

    .line 139
    move/from16 v40, v12

    .end local v12    # "flags":I
    .local v40, "flags":I
    add-int/lit8 v12, v5, 0x10

    invoke-direct {v0, v7, v12}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMemoryReader;->s32([BI)I

    move-result v12

    .line 140
    move/from16 v41, v14

    .end local v14    # "identity":I
    .local v41, "identity":I
    add-int/lit8 v14, v5, 0x14

    invoke-direct {v0, v7, v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMemoryReader;->s32([BI)I

    move-result v14

    .line 137
    invoke-direct {v10, v11, v12, v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;-><init>(III)V

    move-object/from16 v38, v10

    .line 142
    .local v38, "npcPosition":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;
    const/4 v10, 0x3

    new-array v11, v10, [Ljava/lang/Integer;

    invoke-virtual/range {v38 .. v38}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;->getXRaw()I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const/4 v14, 0x0

    aput-object v12, v11, v14

    invoke-virtual/range {v38 .. v38}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;->getYRaw()I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const/16 v17, 0x1

    aput-object v12, v11, v17

    invoke-virtual/range {v38 .. v38}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;->getZRaw()I

    move-result v12

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const/16 v18, 0x2

    aput-object v12, v11, v18

    invoke-static {v11}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v11

    check-cast v11, Ljava/lang/Iterable;

    .local v11, "$this$any$iv":Ljava/lang/Iterable;
    const/4 v12, 0x0

    .line 256
    .local v12, "$i$f$any":I
    instance-of v10, v11, Ljava/util/Collection;

    if-eqz v10, :cond_15

    move-object v10, v11

    check-cast v10, Ljava/util/Collection;

    invoke-interface {v10}, Ljava/util/Collection;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_15

    goto :goto_11

    .line 257
    :cond_15
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_f
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v20

    if-eqz v20, :cond_18

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v20

    .local v20, "element$iv":Ljava/lang/Object;
    move-object/from16 v32, v20

    check-cast v32, Ljava/lang/Number;

    invoke-virtual/range {v32 .. v32}, Ljava/lang/Number;->intValue()I

    move-result v14

    .local v14, "it":I
    const/16 v32, 0x0

    .line 143
    .local v32, "$i$a$-any-BreathOfFireIVMemoryReader$readFrame$npcs$1$1$1":I
    move-object/from16 v34, v10

    move-object/from16 v33, v11

    .end local v11    # "$this$any$iv":Ljava/lang/Iterable;
    .local v33, "$this$any$iv":Ljava/lang/Iterable;
    int-to-long v10, v14

    invoke-static {v10, v11}, Ljava/lang/Math;->abs(J)J

    move-result-wide v10

    cmp-long v10, v10, v25

    if-lez v10, :cond_16

    move/from16 v10, v17

    goto :goto_10

    :cond_16
    const/4 v10, 0x0

    .line 257
    .end local v14    # "it":I
    .end local v32    # "$i$a$-any-BreathOfFireIVMemoryReader$readFrame$npcs$1$1$1":I
    :goto_10
    if-eqz v10, :cond_17

    move/from16 v14, v17

    goto :goto_11

    :cond_17
    move-object/from16 v11, v33

    move-object/from16 v10, v34

    const/4 v14, 0x0

    goto :goto_f

    .line 258
    .end local v20    # "element$iv":Ljava/lang/Object;
    .end local v33    # "$this$any$iv":Ljava/lang/Iterable;
    .restart local v11    # "$this$any$iv":Ljava/lang/Iterable;
    :cond_18
    move-object/from16 v33, v11

    .end local v11    # "$this$any$iv":Ljava/lang/Iterable;
    .restart local v33    # "$this$any$iv":Ljava/lang/Iterable;
    const/4 v14, 0x0

    .line 142
    .end local v12    # "$i$f$any":I
    .end local v33    # "$this$any$iv":Ljava/lang/Iterable;
    :goto_11
    if-eqz v14, :cond_19

    .line 145
    goto :goto_12

    .line 146
    :cond_19
    nop

    .line 147
    new-instance v10, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveNpc;

    .line 148
    nop

    .line 149
    nop

    .line 150
    nop

    .line 149
    add-int/lit8 v11, v5, 0x18

    aget-byte v11, v7, v11

    .line 150
    nop

    .line 149
    and-int/lit16 v11, v11, 0xff

    .line 151
    add-int/lit8 v12, v5, 0x4

    aget-byte v12, v7, v12

    and-int/lit16 v12, v12, 0xff

    .line 152
    add-int/lit8 v14, v5, 0x54

    aget-byte v14, v7, v14

    and-int/lit16 v14, v14, 0xff

    .line 153
    add-int/lit8 v20, v5, 0x4c

    aget-byte v20, v7, v20

    and-int/lit8 v37, v20, 0x6

    .line 154
    nop

    .line 147
    move-object/from16 v32, v10

    move/from16 v33, v6

    move/from16 v34, v11

    move/from16 v35, v12

    move/from16 v36, v14

    invoke-direct/range {v32 .. v38}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveNpc;-><init>(IIIIILcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;)V

    .line 146
    invoke-interface {v4, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 157
    goto :goto_12

    .line 136
    .end local v22    # "flags":I
    .end local v38    # "npcPosition":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;
    .end local v39    # "$i$a$-repeat-BreathOfFireIVMemoryReader$readFrame$npcs$1$1":I
    .end local v40    # "flags":I
    .end local v41    # "identity":I
    .restart local v10    # "flags":I
    .local v11, "$i$a$-repeat-BreathOfFireIVMemoryReader$readFrame$npcs$1$1":I
    .local v12, "flags":I
    .local v14, "identity":I
    :cond_1a
    move/from16 v22, v10

    move/from16 v39, v11

    move/from16 v40, v12

    move/from16 v41, v14

    const/16 v17, 0x1

    const/16 v18, 0x2

    .line 133
    .end local v5    # "offset":I
    .end local v6    # "slot":I
    .end local v10    # "flags":I
    .end local v11    # "$i$a$-repeat-BreathOfFireIVMemoryReader$readFrame$npcs$1$1":I
    .end local v12    # "flags":I
    .end local v14    # "identity":I
    .restart local v40    # "flags":I
    .restart local v41    # "identity":I
    :goto_12
    add-int/lit8 v13, v13, 0x1

    move/from16 v5, v16

    move/from16 v10, v28

    move/from16 v12, v40

    move/from16 v14, v41

    goto/16 :goto_e

    .line 158
    .end local v16    # "$i$a$-buildList-BreathOfFireIVMemoryReader$readFrame$npcs$1":I
    .end local v28    # "actor":I
    .end local v40    # "flags":I
    .end local v41    # "identity":I
    .local v5, "$i$a$-buildList-BreathOfFireIVMemoryReader$readFrame$npcs$1":I
    .local v10, "actor":I
    .restart local v12    # "flags":I
    .restart local v14    # "identity":I
    :cond_1b
    move/from16 v16, v5

    .line 132
    .end local v4    # "$this$readFrame_u24lambda_u2413":Ljava/util/List;
    .end local v5    # "$i$a$-buildList-BreathOfFireIVMemoryReader$readFrame$npcs$1":I
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->build(Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    .line 159
    .local v2, "npcs":Ljava/util/List;
    new-instance v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;

    .line 160
    nop

    .line 161
    nop

    .line 162
    nop

    .line 163
    add-int v5, v9, v3

    and-int/lit16 v5, v5, 0xff

    .line 164
    nop

    .line 165
    nop

    .line 166
    nop

    .line 167
    nop

    .line 159
    move-object/from16 v18, v4

    move/from16 v20, v8

    move/from16 v21, v9

    move/from16 v22, v5

    move/from16 v25, v1

    move-object/from16 v26, v2

    invoke-direct/range {v18 .. v26}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLiveFrame;-><init>(Ljava/lang/String;IIIILcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;ILjava/util/List;)V

    return-object v4

    .line 119
    .end local v3    # "relativeDescriptor":I
    .end local v24    # "position":Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVLivePosition;
    .end local v27    # "reads":Ljava/util/Map;
    .end local v29    # "field":[B
    .end local v30    # "actors":[B
    .end local v31    # "selector":I
    .local v1, "reads":Ljava/util/Map;
    .local v2, "field":[B
    .local v4, "actors":[B
    .local v5, "selector":I
    :cond_1c
    move-object/from16 v27, v1

    move-object/from16 v29, v2

    move-object/from16 v30, v4

    move/from16 v31, v5

    move/from16 v28, v10

    move/from16 v40, v12

    move/from16 v41, v14

    .end local v1    # "reads":Ljava/util/Map;
    .end local v2    # "field":[B
    .end local v4    # "actors":[B
    .end local v5    # "selector":I
    .end local v10    # "actor":I
    .end local v12    # "flags":I
    .end local v14    # "identity":I
    .restart local v27    # "reads":Ljava/util/Map;
    .restart local v28    # "actor":I
    .restart local v29    # "field":[B
    .restart local v30    # "actors":[B
    .restart local v31    # "selector":I
    .restart local v40    # "flags":I
    .restart local v41    # "identity":I
    :goto_13
    const/4 v1, 0x0

    return-object v1

    .line 107
    .end local v7    # "npcActors":[B
    .end local v8    # "areaId":I
    .end local v9    # "baseDescriptor":I
    .end local v15    # "directlyControlled":I
    .end local v19    # "areaKey":Ljava/lang/String;
    .end local v27    # "reads":Ljava/util/Map;
    .end local v28    # "actor":I
    .end local v29    # "field":[B
    .end local v30    # "actors":[B
    .end local v31    # "selector":I
    .end local v40    # "flags":I
    .end local v41    # "identity":I
    .restart local v1    # "reads":Ljava/util/Map;
    .restart local v2    # "field":[B
    .restart local v4    # "actors":[B
    .restart local v5    # "selector":I
    :cond_1d
    move-object/from16 v27, v1

    move-object/from16 v29, v2

    move-object v1, v3

    move-object/from16 v30, v4

    move/from16 v31, v5

    .end local v1    # "reads":Ljava/util/Map;
    .end local v2    # "field":[B
    .end local v4    # "actors":[B
    .end local v5    # "selector":I
    .restart local v27    # "reads":Ljava/util/Map;
    .restart local v29    # "field":[B
    .restart local v30    # "actors":[B
    .restart local v31    # "selector":I
    goto :goto_14

    .line 108
    .end local v27    # "reads":Ljava/util/Map;
    .end local v29    # "field":[B
    .end local v30    # "actors":[B
    .end local v31    # "selector":I
    .restart local v1    # "reads":Ljava/util/Map;
    .restart local v2    # "field":[B
    .restart local v4    # "actors":[B
    .restart local v5    # "selector":I
    :cond_1e
    move-object/from16 v27, v1

    move-object/from16 v29, v2

    move-object v1, v3

    move-object/from16 v30, v4

    move/from16 v31, v5

    .end local v1    # "reads":Ljava/util/Map;
    .end local v2    # "field":[B
    .end local v4    # "actors":[B
    .end local v5    # "selector":I
    .restart local v27    # "reads":Ljava/util/Map;
    .restart local v29    # "field":[B
    .restart local v30    # "actors":[B
    .restart local v31    # "selector":I
    :goto_14
    return-object v1

    .line 106
    .end local v23    # "cameraAngle":I
    .end local v27    # "reads":Ljava/util/Map;
    .end local v29    # "field":[B
    .end local v30    # "actors":[B
    .end local v31    # "selector":I
    .restart local v1    # "reads":Ljava/util/Map;
    .restart local v2    # "field":[B
    .restart local v4    # "actors":[B
    .restart local v5    # "selector":I
    :cond_1f
    move-object/from16 v27, v1

    move-object/from16 v29, v2

    move-object v1, v3

    move-object/from16 v30, v4

    move/from16 v31, v5

    .end local v1    # "reads":Ljava/util/Map;
    .end local v2    # "field":[B
    .end local v4    # "actors":[B
    .end local v5    # "selector":I
    .restart local v27    # "reads":Ljava/util/Map;
    .restart local v29    # "field":[B
    .restart local v30    # "actors":[B
    .restart local v31    # "selector":I
    goto :goto_15

    .line 105
    .end local v27    # "reads":Ljava/util/Map;
    .end local v29    # "field":[B
    .end local v30    # "actors":[B
    .end local v31    # "selector":I
    .restart local v1    # "reads":Ljava/util/Map;
    .restart local v2    # "field":[B
    .restart local v4    # "actors":[B
    .restart local v5    # "selector":I
    :cond_20
    move-object/from16 v27, v1

    move-object/from16 v29, v2

    move-object v1, v3

    move-object/from16 v30, v4

    move/from16 v31, v5

    .line 106
    .end local v1    # "reads":Ljava/util/Map;
    .end local v2    # "field":[B
    .end local v4    # "actors":[B
    .end local v5    # "selector":I
    .restart local v27    # "reads":Ljava/util/Map;
    .restart local v29    # "field":[B
    .restart local v30    # "actors":[B
    .restart local v31    # "selector":I
    :goto_15
    return-object v1

    .line 101
    .end local v27    # "reads":Ljava/util/Map;
    .end local v29    # "field":[B
    .end local v30    # "actors":[B
    .end local v31    # "selector":I
    .restart local v1    # "reads":Ljava/util/Map;
    .restart local v2    # "field":[B
    .restart local v4    # "actors":[B
    :cond_21
    move-object/from16 v27, v1

    move-object/from16 v29, v2

    move-object v1, v3

    move-object/from16 v30, v4

    .end local v1    # "reads":Ljava/util/Map;
    .end local v2    # "field":[B
    .end local v4    # "actors":[B
    .restart local v27    # "reads":Ljava/util/Map;
    .restart local v29    # "field":[B
    .restart local v30    # "actors":[B
    goto :goto_16

    .line 102
    .end local v27    # "reads":Ljava/util/Map;
    .end local v29    # "field":[B
    .end local v30    # "actors":[B
    .restart local v1    # "reads":Ljava/util/Map;
    .restart local v2    # "field":[B
    .restart local v4    # "actors":[B
    :cond_22
    move-object/from16 v27, v1

    move-object/from16 v29, v2

    move-object v1, v3

    move-object/from16 v30, v4

    .line 103
    .end local v1    # "reads":Ljava/util/Map;
    .end local v2    # "field":[B
    .end local v4    # "actors":[B
    .restart local v27    # "reads":Ljava/util/Map;
    .restart local v29    # "field":[B
    .restart local v30    # "actors":[B
    :goto_16
    return-object v1

    .line 100
    .end local v27    # "reads":Ljava/util/Map;
    .end local v29    # "field":[B
    .end local v30    # "actors":[B
    .restart local v1    # "reads":Ljava/util/Map;
    .restart local v2    # "field":[B
    :cond_23
    move-object/from16 v27, v1

    move-object/from16 v29, v2

    move-object v1, v3

    .end local v1    # "reads":Ljava/util/Map;
    .end local v2    # "field":[B
    .restart local v27    # "reads":Ljava/util/Map;
    .restart local v29    # "field":[B
    :goto_17
    return-object v1

    .line 99
    .end local v27    # "reads":Ljava/util/Map;
    .end local v29    # "field":[B
    .restart local v1    # "reads":Ljava/util/Map;
    :cond_24
    move-object/from16 v27, v1

    move-object v1, v3

    .end local v1    # "reads":Ljava/util/Map;
    .restart local v27    # "reads":Ljava/util/Map;
    :goto_18
    return-object v1
.end method

.method public final readWorldPosition()Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVWorldPosition;
    .locals 11

    .line 62
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMemoryReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 64
    const/4 v1, 0x3

    new-array v1, v1, [Lkotlin/Pair;

    const-wide/32 v2, 0x116fbe

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    const/4 v3, 0x2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v2, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v5

    const/4 v6, 0x0

    aput-object v5, v1, v6

    .line 65
    const-wide/32 v7, 0x116fc6

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-static {v5, v4}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v4

    const/4 v7, 0x1

    aput-object v4, v1, v7

    .line 64
    nop

    .line 66
    const-wide/32 v8, 0x117084

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-static {v4, v8}, Lkotlin/TuplesKt;->to(Ljava/lang/Object;Ljava/lang/Object;)Lkotlin/Pair;

    move-result-object v8

    aput-object v8, v1, v3

    .line 64
    nop

    .line 63
    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 68
    nop

    .line 62
    const-wide/16 v8, 0xfa

    invoke-virtual {v0, v1, v8, v9}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->readBatch(Ljava/util/List;J)Ljava/util/Map;

    move-result-object v0

    .line 70
    .local v0, "reads":Ljava/util/Map;
    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    const/4 v2, 0x0

    if-eqz v1, :cond_b

    move-object v8, v1

    .line 252
    .local v8, "it":[B
    const/4 v9, 0x0

    .line 70
    .local v9, "$i$a$-takeIf-BreathOfFireIVMemoryReader$readWorldPosition$x$1":I
    array-length v10, v8

    if-ne v10, v3, :cond_0

    move v8, v7

    goto :goto_0

    :cond_0
    move v8, v6

    .end local v8    # "it":[B
    .end local v9    # "$i$a$-takeIf-BreathOfFireIVMemoryReader$readWorldPosition$x$1":I
    :goto_0
    if-eqz v8, :cond_1

    goto :goto_1

    :cond_1
    move-object v1, v2

    :goto_1
    if-eqz v1, :cond_b

    .line 252
    .local v1, "it":[B
    const/4 v8, 0x0

    .line 70
    .local v8, "$i$a$-let-BreathOfFireIVMemoryReader$readWorldPosition$x$2":I
    invoke-direct {p0, v1, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMemoryReader;->u16([BI)I

    move-result v1

    .line 72
    .end local v8    # "$i$a$-let-BreathOfFireIVMemoryReader$readWorldPosition$x$2":I
    .local v1, "x":I
    invoke-interface {v0, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [B

    if-eqz v5, :cond_a

    move-object v8, v5

    .line 252
    .local v8, "it":[B
    const/4 v9, 0x0

    .line 72
    .local v9, "$i$a$-takeIf-BreathOfFireIVMemoryReader$readWorldPosition$y$1":I
    array-length v10, v8

    if-ne v10, v3, :cond_2

    move v3, v7

    goto :goto_2

    :cond_2
    move v3, v6

    .end local v8    # "it":[B
    .end local v9    # "$i$a$-takeIf-BreathOfFireIVMemoryReader$readWorldPosition$y$1":I
    :goto_2
    if-eqz v3, :cond_3

    goto :goto_3

    :cond_3
    move-object v5, v2

    :goto_3
    if-eqz v5, :cond_a

    move-object v3, v5

    .line 252
    .local v3, "it":[B
    const/4 v5, 0x0

    .line 72
    .local v5, "$i$a$-let-BreathOfFireIVMemoryReader$readWorldPosition$y$2":I
    invoke-direct {p0, v3, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMemoryReader;->u16([BI)I

    move-result v3

    .line 74
    .end local v5    # "$i$a$-let-BreathOfFireIVMemoryReader$readWorldPosition$y$2":I
    .local v3, "y":I
    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    if-eqz v4, :cond_9

    invoke-static {v4}, Lkotlin/collections/ArraysKt;->singleOrNull([B)Ljava/lang/Byte;

    move-result-object v4

    if-eqz v4, :cond_9

    invoke-virtual {v4}, Ljava/lang/Byte;->byteValue()B

    move-result v4

    and-int/lit16 v4, v4, 0xff

    .line 75
    .local v4, "node":I
    const/16 v5, 0x100

    if-ltz v1, :cond_4

    if-ge v1, v5, :cond_4

    move v8, v7

    goto :goto_4

    :cond_4
    move v8, v6

    :goto_4
    if-eqz v8, :cond_8

    if-ltz v3, :cond_5

    if-ge v3, v5, :cond_5

    move v5, v7

    goto :goto_5

    :cond_5
    move v5, v6

    :goto_5
    if-eqz v5, :cond_8

    if-ltz v4, :cond_6

    const/16 v5, 0x80

    if-ge v4, v5, :cond_6

    move v6, v7

    :cond_6
    if-nez v6, :cond_7

    goto :goto_6

    .line 76
    :cond_7
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVWorldPosition;

    invoke-direct {v2, v1, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVWorldPosition;-><init>(III)V

    return-object v2

    .line 75
    :cond_8
    :goto_6
    return-object v2

    .line 74
    .end local v4    # "node":I
    :cond_9
    return-object v2

    .line 73
    .end local v3    # "y":I
    :cond_a
    return-object v2

    .line 71
    .end local v1    # "x":I
    :cond_b
    return-object v2
.end method

.method public final worldMapActive()Ljava/lang/Boolean;
    .locals 1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMemoryReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;
    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattleSupport;->world(Ljava/lang/Object;)Ljava/lang/Boolean;
    move-result-object v0
    return-object v0
.end method
