.class public final Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVWorldState;
.super Ljava/lang/Object;
.source "DragonQuestIVWorldState.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVWorldState$Data;
    }
.end annotation


# static fields
.field private static final HEADERS:[[B

.field private static final MODULE_IDS:[I


# direct methods
.method static constructor <clinit>()V
    .locals 10

    .line 5
    const/16 v0, 0x9

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVWorldState;->MODULE_IDS:[I

    .line 6
    nop

    .line 7
    const-string v0, "9f0100001800000000000000cc0e00004700000017000000000000000000000016000000000000000000000000000000"

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVWorldState;->hex(Ljava/lang/String;)[B

    move-result-object v1

    .line 8
    const-string v0, "f30100000f00000000000000b40e00003500000016000000000000000000000015000000000000000000000000000000"

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVWorldState;->hex(Ljava/lang/String;)[B

    move-result-object v2

    .line 9
    const-string v0, "080200001100000000000000481b0000aa00000019000000000000000000000014000000000000000000000000000000"

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVWorldState;->hex(Ljava/lang/String;)[B

    move-result-object v3

    .line 10
    const-string v0, "0b02000004000000000000008c0300001a0000000c00000000000000000000000c000000000000000000000000000000"

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVWorldState;->hex(Ljava/lang/String;)[B

    move-result-object v4

    .line 11
    const-string v0, "0d0200001400000008000000581200004b00000011000000020000000000000010000000000000000000000000000000"

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVWorldState;->hex(Ljava/lang/String;)[B

    move-result-object v5

    .line 12
    const-string v0, "c603000010000000c8000000ec160000530000000d00000001000000000000000a000000000000000000000000000000"

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVWorldState;->hex(Ljava/lang/String;)[B

    move-result-object v6

    .line 13
    const-string v0, "e40300001000000000000000dc0b00002100000012000000000000000000000012000000000000000000000000000000"

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVWorldState;->hex(Ljava/lang/String;)[B

    move-result-object v7

    .line 14
    const-string v0, "3e0400000c00000000000000280600002c00000011000000000000000000000010000000000000000000000000000000"

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVWorldState;->hex(Ljava/lang/String;)[B

    move-result-object v8

    .line 15
    const-string v0, "9c040000120000000000000040140000670000001c00000000000000000000001a000000000000000000000000000000"

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVWorldState;->hex(Ljava/lang/String;)[B

    move-result-object v9

    filled-new-array/range {v1 .. v9}, [[B

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVWorldState;->HEADERS:[[B

    .line 6
    return-void

    nop

    :array_0
    .array-data 4
        0x19f
        0x1f3
        0x208
        0x20b
        0x20d
        0x3c6
        0x3e4
        0x43e
        0x49c
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static decode([BLcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;)Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVWorldState$Data;
    .locals 6

    .line 30
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVWorldState;->moduleId([B)I

    move-result p0

    const/4 v0, 0x0

    if-ltz p0, :cond_3

    if-eqz p1, :cond_3

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->scriptId:I

    if-ne v1, p0, :cond_3

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->player:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;

    if-eqz v1, :cond_3

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->camera:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Camera;

    if-nez v1, :cond_0

    goto :goto_1

    .line 31
    :cond_0
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->player:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;

    .line 32
    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->slot:I

    if-nez v2, :cond_2

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->graphic:I

    if-eqz v2, :cond_2

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->x:I

    int-to-long v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->abs(J)J

    move-result-wide v2

    const-wide/32 v4, 0xf4240

    cmp-long v2, v2, v4

    if-gtz v2, :cond_2

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->y:I

    int-to-long v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->abs(J)J

    move-result-wide v2

    cmp-long v2, v2, v4

    if-gtz v2, :cond_2

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->z:I

    int-to-long v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->abs(J)J

    move-result-wide v2

    cmp-long v2, v2, v4

    if-lez v2, :cond_1

    goto :goto_0

    .line 33
    :cond_1
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVWorldState$Data;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->camera:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Camera;

    invoke-direct {v0, p0, v1, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVWorldState$Data;-><init>(ILcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Camera;)V

    return-object v0

    .line 32
    :cond_2
    :goto_0
    return-object v0

    .line 30
    :cond_3
    :goto_1
    return-object v0
.end method

.method private static hex(Ljava/lang/String;)[B
    .locals 5

    .line 19
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    new-array v1, v0, [B

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_0

    mul-int/lit8 v3, v2, 0x2

    add-int/lit8 v4, v3, 0x2

    invoke-virtual {p0, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x10

    invoke-static {v3, v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v3

    int-to-byte v3, v3

    aput-byte v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method public static key([B)Ljava/lang/String;
    .locals 2

    .line 28
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVWorldState;->moduleId([B)I

    move-result p0

    if-gez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "world:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public static moduleId([B)I
    .locals 7

    .line 22
    const/4 v0, -0x1

    if-eqz p0, :cond_5

    array-length v1, p0

    const/16 v2, 0x30

    if-eq v1, v2, :cond_0

    goto :goto_2

    :cond_0
    const/4 v1, 0x0

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState;->integer([BI)I

    move-result v3

    .line 23
    move v4, v1

    :goto_0
    sget-object v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVWorldState;->MODULE_IDS:[I

    array-length v5, v5

    if-ge v4, v5, :cond_4

    sget-object v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVWorldState;->MODULE_IDS:[I

    aget v5, v5, v4

    if-ne v5, v3, :cond_3

    .line 24
    sget-object v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVWorldState;->HEADERS:[[B

    aget-object v4, v5, v4

    :goto_1
    if-ge v1, v2, :cond_2

    aget-byte v5, p0, v1

    aget-byte v6, v4, v1

    if-eq v5, v6, :cond_1

    return v0

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_2
    return v3

    .line 23
    :cond_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 26
    :cond_4
    return v0

    .line 22
    :cond_5
    :goto_2
    return v0
.end method
