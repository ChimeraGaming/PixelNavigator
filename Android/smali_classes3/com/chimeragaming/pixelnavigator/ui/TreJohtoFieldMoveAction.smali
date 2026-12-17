.class public final Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoveAction;
.super Ljava/lang/Object;
.source "TreJohtoFieldMoveAction.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoveAction$Screen;
    }
.end annotation


# static fields
.field private static final COUNT:J = 0x202516dL

.field private static final PARTY:J = 0x2025170L


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static awaitCursor(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;II)I
    .locals 5

    .line 102
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x226

    add-long/2addr v0, v2

    .line 103
    :goto_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    cmp-long v2, v2, v0

    if-gez v2, :cond_2

    .line 104
    const/4 v2, 0x1

    const-wide/16 v3, 0x46

    invoke-static {p0, p1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoveAction;->awaitParty(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;IZJ)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoveAction$Screen;

    move-result-object v2

    .line 105
    if-nez v2, :cond_0

    goto :goto_0

    .line 106
    :cond_0
    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoveAction$Screen;->kind:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoveAction$Screen;->pixels:[I

    invoke-static {v3, v2, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->currentIndex(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;[II)I

    move-result v2

    .line 107
    if-ltz v2, :cond_1

    if-eq v2, p2, :cond_1

    return v2

    .line 108
    :cond_1
    goto :goto_0

    .line 109
    :cond_2
    const/4 p0, -0x1

    return p0
.end method

.method private static awaitParty(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;IZJ)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoveAction$Screen;
    .locals 3

    .line 90
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    add-long/2addr v0, p3

    .line 91
    nop

    .line 92
    :cond_0
    :goto_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p3

    cmp-long p3, p3, v0

    if-gez p3, :cond_3

    .line 93
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoveAction;->capture(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoveAction$Screen;

    move-result-object p3

    .line 94
    if-eqz p3, :cond_0

    iget-object p4, p3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoveAction$Screen;->kind:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->PARTY:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    if-eq p4, v2, :cond_1

    goto :goto_0

    .line 95
    :cond_1
    if-eqz p2, :cond_2

    iget-object p4, p3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoveAction$Screen;->kind:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    iget-object v2, p3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoveAction$Screen;->pixels:[I

    invoke-static {p4, v2, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->currentIndex(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;[II)I

    move-result p4

    if-gez p4, :cond_2

    goto :goto_0

    .line 96
    :cond_2
    nop

    .line 97
    goto :goto_1

    .line 92
    :cond_3
    const/4 p3, 0x0

    .line 99
    :goto_1
    return-object p3
.end method

.method private static awaitPopup(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;II)I
    .locals 6

    .line 112
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x352

    add-long/2addr v0, v2

    .line 113
    :goto_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    cmp-long v2, v2, v0

    if-gez v2, :cond_2

    .line 114
    const/4 v2, 0x0

    const-wide/16 v3, 0x46

    const/4 v5, 0x1

    invoke-static {p0, v5, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoveAction;->awaitParty(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;IZJ)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoveAction$Screen;

    move-result-object v2

    .line 115
    if-nez v2, :cond_0

    goto :goto_0

    .line 116
    :cond_0
    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoveAction$Screen;->pixels:[I

    invoke-static {v2, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoveAction;->popupRow([II)I

    move-result v2

    .line 117
    if-ltz v2, :cond_1

    if-eq v2, p2, :cond_1

    return v2

    .line 118
    :cond_1
    goto :goto_0

    .line 119
    :cond_2
    const/4 p0, -0x1

    return p0
.end method

.method private static capture(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoveAction$Screen;
    .locals 7

    .line 48
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector;->callback2(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)J

    move-result-wide v0

    .line 49
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame;->capture(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;

    move-result-object v2

    .line 50
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector;->callback2(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)J

    move-result-wide v3

    .line 51
    const/4 p0, 0x0

    if-eqz v2, :cond_2

    const-wide/16 v5, 0x0

    cmp-long v5, v0, v5

    if-eqz v5, :cond_2

    cmp-long v0, v0, v3

    if-eqz v0, :cond_0

    goto :goto_0

    .line 52
    :cond_0
    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame;->renderArgb(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;)[I

    move-result-object v0

    .line 53
    if-nez v0, :cond_1

    return-object p0

    .line 54
    :cond_1
    new-instance p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoveAction$Screen;

    invoke-static {v2, v3, v4, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector;->detect(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;J[I)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    move-result-object v1

    invoke-direct {p0, v1, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoveAction$Screen;-><init>(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;[I)V

    return-object p0

    .line 51
    :cond_2
    :goto_0
    return-object p0
.end method

.method private static contains([II)Z
    .locals 4

    .line 41
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    aget v3, p0, v2

    if-ne v3, p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method private static fieldLabel(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;I)Ljava/lang/String;
    .locals 5

    .line 43
    const/4 v0, 0x2

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoves;->partyChoices(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;I)[Ljava/lang/String;

    move-result-object v0

    .line 44
    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoves;->moveId(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;Ljava/lang/String;)I

    move-result v4

    if-ne v4, p1, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 45
    :cond_1
    const-string p0, ""

    return-object p0
.end method

.method private static half([BI)I
    .locals 1

    .line 20
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method private static popup([I)Z
    .locals 9

    .line 57
    nop

    .line 58
    const/4 v0, 0x0

    const/16 v1, 0x68

    move v2, v0

    move v3, v2

    :goto_0
    const/16 v4, 0x82

    if-ge v1, v4, :cond_2

    const/16 v4, 0x98

    :goto_1
    const/16 v5, 0xe9

    if-ge v4, v5, :cond_1

    .line 59
    mul-int/lit16 v5, v1, 0xf0

    add-int/2addr v5, v4

    aget v5, p0, v5

    shr-int/lit8 v6, v5, 0x10

    and-int/lit16 v6, v6, 0xff

    shr-int/lit8 v7, v5, 0x8

    and-int/lit16 v7, v7, 0xff

    and-int/lit16 v5, v5, 0xff

    .line 60
    const/16 v8, 0xeb

    if-lt v6, v8, :cond_0

    if-lt v7, v8, :cond_0

    if-lt v5, v8, :cond_0

    add-int/lit8 v2, v2, 0x1

    .line 61
    :cond_0
    add-int/lit8 v3, v3, 0x1

    .line 58
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 63
    :cond_2
    mul-int/lit8 v2, v2, 0x5

    mul-int/lit8 v3, v3, 0x3

    if-le v2, v3, :cond_3

    const/4 v0, 0x1

    :cond_3
    return v0
.end method

.method private static popupRow([II)I
    .locals 4

    .line 78
    const/4 v0, -0x1

    if-eqz p0, :cond_4

    const/4 v1, 0x3

    if-lt p1, v1, :cond_4

    const/16 v1, 0x8

    if-gt p1, v1, :cond_4

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoveAction;->popup([I)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    .line 79
    :cond_0
    nop

    .line 80
    const/4 v1, 0x0

    move v2, v0

    :goto_0
    if-ge v1, p1, :cond_3

    .line 81
    add-int/lit8 v3, p1, -0x1

    sub-int/2addr v3, v1

    mul-int/lit8 v3, v3, 0x10

    rsub-int v3, v3, 0x8b

    .line 82
    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoveAction;->triangle([II)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 83
    if-ltz v2, :cond_1

    return v0

    .line 84
    :cond_1
    move v2, v1

    .line 80
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 87
    :cond_3
    return v2

    .line 78
    :cond_4
    :goto_1
    return v0
.end method

.method private static triangle([II)Z
    .locals 10

    .line 66
    nop

    .line 67
    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    :goto_0
    const/16 v3, 0x9

    const/4 v4, 0x1

    if-ge v1, v3, :cond_4

    .line 68
    rsub-int/lit8 v3, v1, 0x4

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    const/4 v5, 0x5

    rsub-int/lit8 v3, v3, 0x5

    .line 69
    move v6, v0

    :goto_1
    if-ge v6, v5, :cond_3

    .line 70
    add-int v7, p1, v1

    mul-int/lit16 v7, v7, 0xf0

    add-int/lit16 v7, v7, 0x99

    add-int/2addr v7, v6

    aget v7, p0, v7

    .line 71
    shr-int/lit8 v8, v7, 0x10

    and-int/lit16 v8, v8, 0xff

    const/16 v9, 0x96

    if-ge v8, v9, :cond_0

    shr-int/lit8 v8, v7, 0x8

    and-int/lit16 v8, v8, 0xff

    if-ge v8, v9, :cond_0

    and-int/lit16 v7, v7, 0xff

    if-ge v7, v9, :cond_0

    move v7, v4

    goto :goto_2

    :cond_0
    move v7, v0

    .line 72
    :goto_2
    if-ge v6, v3, :cond_1

    move v8, v4

    goto :goto_3

    :cond_1
    move v8, v0

    :goto_3
    if-eq v7, v8, :cond_2

    add-int/lit8 v2, v2, 0x1

    .line 69
    :cond_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 67
    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 75
    :cond_4
    const/4 p0, 0x2

    if-gt v2, p0, :cond_5

    move v0, v4

    :cond_5
    return v0
.end method

.method public static use(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;I)Ljava/lang/String;
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 124
    move-object/from16 v0, p0

    move/from16 v1, p1

    const-string v2, "close"

    invoke-static/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoveAction;->fieldLabel(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;I)Ljava/lang/String;

    move-result-object v3

    .line 125
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_18

    .line 126
    new-instance v4, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-direct {v4}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;-><init>()V

    .line 127
    nop

    .line 128
    nop

    .line 129
    nop

    .line 131
    const/4 v5, 0x0

    const/4 v6, 0x0

    :try_start_0
    invoke-static {v4, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoveAction;->verifyMember(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;I)V

    .line 132
    new-instance v7, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;

    invoke-direct {v7}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 133
    :try_start_1
    new-instance v8, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;

    invoke-direct {v8, v7, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;-><init>(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 134
    :try_start_2
    sget-object v5, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;->PARTY:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;

    invoke-virtual {v8, v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->open(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;)Z

    move-result v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    const-string v9, "."

    if-eqz v5, :cond_15

    .line 136
    const-wide/32 v10, 0x202516d

    const/4 v5, 0x1

    :try_start_3
    invoke-virtual {v4, v10, v11, v5}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v10

    aget-byte v10, v10, v6

    and-int/lit16 v10, v10, 0xff

    .line 137
    const-wide/16 v11, 0x578

    invoke-static {v4, v10, v6, v11, v12}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoveAction;->awaitParty(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;IZJ)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoveAction$Screen;

    move-result-object v11

    .line 138
    if-eqz v11, :cond_14

    .line 139
    iget-object v12, v11, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoveAction$Screen;->kind:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    iget-object v13, v11, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoveAction$Screen;->pixels:[I

    invoke-static {v12, v13, v10}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->currentIndex(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;[II)I

    move-result v12

    .line 140
    if-gez v12, :cond_2

    .line 143
    iget-object v11, v11, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoveAction$Screen;->pixels:[I

    invoke-static {v11}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoveAction;->popup([I)Z

    move-result v11

    if-eqz v11, :cond_1

    const/4 v11, 0x2

    invoke-virtual {v7, v11}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->press(I)Z

    move-result v11

    if-eqz v11, :cond_1

    .line 145
    const-wide/16 v11, 0x44c

    invoke-static {v4, v10, v5, v11, v12}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoveAction;->awaitParty(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;IZJ)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoveAction$Screen;

    move-result-object v11

    .line 146
    if-eqz v11, :cond_0

    .line 147
    iget-object v12, v11, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoveAction$Screen;->kind:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    iget-object v11, v11, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoveAction$Screen;->pixels:[I

    invoke-static {v12, v11, v10}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoTouchMapper;->currentIndex(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;[II)I

    move-result v12

    goto :goto_0

    .line 146
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "The game Party menu did not return."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 144
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Close the in-game popup and try again."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 149
    :cond_2
    :goto_0
    move v11, v6

    :goto_1
    iget v13, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->slot:I

    const/16 v15, 0x40

    const/16 v14, 0x8

    if-eq v12, v13, :cond_8

    if-ge v11, v14, :cond_8

    .line 150
    if-nez v12, :cond_3

    const/16 v14, 0x10

    goto :goto_2

    :cond_3
    iget v13, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->slot:I

    if-nez v13, :cond_4

    .line 151
    const/16 v14, 0x20

    goto :goto_2

    :cond_4
    iget v13, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->slot:I

    if-ge v12, v13, :cond_5

    const/16 v14, 0x80

    goto :goto_2

    :cond_5
    move v14, v15

    .line 152
    :goto_2
    invoke-virtual {v7, v14}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->press(I)Z

    move-result v13

    if-eqz v13, :cond_7

    .line 153
    invoke-static {v4, v10, v12}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoveAction;->awaitCursor(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;II)I

    move-result v12

    .line 154
    if-ltz v12, :cond_6

    .line 149
    add-int/lit8 v11, v11, 0x1

    goto :goto_1

    .line 154
    :cond_6
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Party cursor did not move."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 152
    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Party navigation was not accepted."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 156
    :cond_8
    iget v11, v0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->slot:I

    if-ne v12, v11, :cond_13

    .line 157
    invoke-static {v4, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoveAction;->verifyMember(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;I)V

    .line 158
    invoke-static {v0, v10}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoves;->partyChoices(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;I)[Ljava/lang/String;

    move-result-object v10

    .line 159
    nop

    .line 160
    move v11, v6

    :goto_3
    array-length v12, v10

    const/4 v13, -0x1

    if-ge v11, v12, :cond_a

    aget-object v12, v10, v11

    invoke-virtual {v12, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_9

    goto :goto_4

    :cond_9
    add-int/lit8 v11, v11, 0x1

    goto :goto_3

    :cond_a
    move v11, v13

    .line 161
    :goto_4
    if-ltz v11, :cond_12

    invoke-virtual {v7, v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->press(I)Z

    move-result v12

    if-eqz v12, :cond_12

    .line 163
    array-length v12, v10

    invoke-static {v4, v12, v13}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoveAction;->awaitPopup(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;II)I

    move-result v12

    .line 164
    if-ltz v12, :cond_11

    .line 165
    move v13, v6

    :goto_5
    if-eq v12, v11, :cond_e

    if-ge v13, v14, :cond_e

    .line 166
    if-ge v12, v11, :cond_b

    const/16 v14, 0x80

    goto :goto_6

    :cond_b
    move v14, v15

    :goto_6
    invoke-virtual {v7, v14}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->press(I)Z

    move-result v14

    if-eqz v14, :cond_d

    .line 168
    array-length v14, v10

    invoke-static {v4, v14, v12}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoveAction;->awaitPopup(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;II)I

    move-result v12

    .line 169
    if-ltz v12, :cond_c

    .line 165
    add-int/lit8 v13, v13, 0x1

    const/16 v14, 0x8

    goto :goto_5

    .line 169
    :cond_c
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Field move cursor did not move."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 167
    :cond_d
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Field move navigation was not accepted."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 171
    :cond_e
    if-ne v12, v11, :cond_10

    .line 172
    invoke-static {v4, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoveAction;->verifyMember(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;I)V

    .line 173
    invoke-virtual {v7, v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->press(I)Z

    move-result v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eqz v0, :cond_f

    .line 175
    nop

    .line 176
    :try_start_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " selected in the game."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 178
    nop

    .line 179
    :try_start_5
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    goto :goto_7

    :catch_0
    move-exception v0

    .line 180
    :goto_7
    :try_start_6
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    new-array v3, v6, [Ljava/lang/Class;

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v2, v6, [Ljava/lang/Object;

    invoke-virtual {v0, v4, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1

    goto :goto_8

    :catch_1
    move-exception v0

    .line 176
    :goto_8
    return-object v1

    .line 178
    :catchall_0
    move-exception v0

    move-object v1, v0

    goto/16 :goto_a

    .line 174
    :cond_f
    :try_start_7
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "The game did not accept "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 171
    :cond_10
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "The field move could not be selected."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 164
    :cond_11
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "The game field move menu did not appear."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 162
    :cond_12
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "The field move menu did not open."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 156
    :cond_13
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Party member could not be selected."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 138
    :cond_14
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "The game Party menu is unavailable."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 135
    :cond_15
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Open the field before using "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 178
    :catchall_1
    move-exception v0

    move-object v1, v0

    goto :goto_9

    :catchall_2
    move-exception v0

    move-object v1, v0

    move-object v8, v5

    goto :goto_9

    :catchall_3
    move-exception v0

    move-object v1, v0

    move-object v7, v5

    move-object v8, v7

    :goto_9
    move v5, v6

    :goto_a
    if-nez v5, :cond_16

    if-eqz v8, :cond_16

    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->isOwned()Z

    move-result v0

    if-eqz v0, :cond_16

    :try_start_8
    invoke-virtual {v8}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->closeOwned()Z
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_2

    goto :goto_b

    :catch_2
    move-exception v0

    .line 179
    :cond_16
    :goto_b
    if-eqz v7, :cond_17

    :try_start_9
    invoke-virtual {v7}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->close()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_3

    goto :goto_c

    :catch_3
    move-exception v0

    .line 180
    :cond_17
    :goto_c
    :try_start_a
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    new-array v3, v6, [Ljava/lang/Class;

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v2, v6, [Ljava/lang/Object;

    invoke-virtual {v0, v4, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_4

    goto :goto_d

    :catch_4
    move-exception v0

    .line 181
    :goto_d
    throw v1

    .line 125
    :cond_18
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "That field move is unavailable."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static verifyMember(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;I)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 22
    const-string v0, "That field move is no longer available."

    if-eqz p1, :cond_4

    iget-boolean v1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->identityAvailable:Z

    if-eqz v1, :cond_4

    iget-boolean v1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->egg:Z

    if-nez v1, :cond_4

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->slot:I

    if-ltz v1, :cond_4

    iget v1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->slot:I

    const/4 v2, 0x6

    if-ge v1, v2, :cond_4

    .line 23
    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoveAction;->fieldLabel(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;I)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoves;->moveId(Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;Ljava/lang/String;)I

    move-result v1

    if-ne v1, p2, :cond_4

    .line 25
    const-wide/32 v1, 0x3003719

    const/4 v3, 0x1

    invoke-virtual {p0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v1

    .line 26
    if-eqz v1, :cond_3

    array-length v2, v1

    if-ne v2, v3, :cond_3

    const/4 v2, 0x0

    aget-byte v1, v1, v2

    and-int/lit8 v1, v1, 0x2

    if-nez v1, :cond_3

    .line 28
    const-wide/32 v4, 0x202516d

    invoke-virtual {p0, v4, v5, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v1

    .line 29
    const-string v4, "Party changed. Try again."

    if-eqz v1, :cond_2

    array-length v5, v1

    if-ne v5, v3, :cond_2

    iget v3, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->slot:I

    aget-byte v1, v1, v2

    and-int/lit16 v1, v1, 0xff

    if-ge v3, v1, :cond_2

    .line 31
    iget v1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->slot:I

    int-to-long v5, v1

    const-wide/16 v7, 0x64

    mul-long/2addr v5, v7

    const-wide/32 v7, 0x2025170

    add-long/2addr v5, v7

    const/16 v1, 0x64

    invoke-virtual {p0, v5, v6, v1}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object p0

    .line 32
    if-eqz p0, :cond_1

    array-length v3, p0

    if-ne v3, v1, :cond_1

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoveAction;->word([BI)J

    move-result-wide v1

    iget-wide v5, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->personality:J

    cmp-long v1, v1, v5

    if-nez v1, :cond_1

    .line 33
    const/4 v1, 0x4

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoveAction;->word([BI)J

    move-result-wide v1

    iget-wide v5, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->otId:J

    cmp-long v1, v1, v5

    if-nez v1, :cond_1

    const/16 v1, 0x54

    aget-byte v1, p0, v1

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->level:I

    int-to-byte v2, v2

    if-ne v1, v2, :cond_1

    .line 34
    const/16 v1, 0x56

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoveAction;->half([BI)I

    move-result v1

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->hp:I

    if-ne v1, v2, :cond_1

    const/16 v1, 0x58

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoveAction;->half([BI)I

    move-result v1

    iget v2, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->maxHp:I

    if-ne v1, v2, :cond_1

    .line 36
    const-string v1, "pokemon_team_rocket_edition_dragonsden"

    iget p1, p1, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Mon;->species:I

    const-string v2, "STANDARD_ENCRYPTED"

    invoke-static {p0, v2, v1, p1}, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord;->decode([BLjava/lang/String;Ljava/lang/String;I)Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;

    move-result-object p0

    .line 38
    if-eqz p0, :cond_0

    iget-boolean p1, p0, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->egg:Z

    if-nez p1, :cond_0

    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/ui/GbaPokemonRecord$Details;->moves:[I

    invoke-static {p0, p2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoveAction;->contains([II)Z

    move-result p0

    if-eqz p0, :cond_0

    .line 40
    return-void

    .line 39
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 35
    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 30
    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 27
    :cond_3
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Field moves are unavailable during battle."

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 24
    :cond_4
    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static word([BI)J
    .locals 7

    .line 18
    aget-byte v0, p0, p1

    int-to-long v0, v0

    const-wide/16 v2, 0xff

    and-long/2addr v0, v2

    add-int/lit8 v4, p1, 0x1

    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x8

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    add-int/lit8 v4, p1, 0x2

    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x10

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    int-to-long p0, p0

    and-long/2addr p0, v2

    const/16 v2, 0x18

    shl-long/2addr p0, v2

    or-long/2addr p0, v0

    return-wide p0
.end method
