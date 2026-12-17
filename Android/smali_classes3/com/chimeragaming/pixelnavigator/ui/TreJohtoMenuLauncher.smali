.class public final Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;
.super Ljava/lang/Object;
.source "TreJohtoMenuLauncher.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;,
        Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;,
        Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;
    }
.end annotation


# static fields
.field private static final FIELD_CALLBACK:J = 0x80bb7edL

.field private static final GAME_CODE:[B

.field private static final MAIN:J = 0x30032e0L

.field private static final MASTER_BALL:[B

.field private static final RARE_CANDY:[B


# instance fields
.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

.field private final input:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;

.field private volatile owned:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 14
    const/4 v0, 0x4

    new-array v0, v0, [B

    fill-array-data v0, :array_0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->GAME_CODE:[B

    .line 15
    const/16 v0, 0x10

    new-array v1, v0, [B

    fill-array-data v1, :array_1

    sput-object v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->MASTER_BALL:[B

    .line 20
    new-array v0, v0, [B

    fill-array-data v0, :array_2

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->RARE_CANDY:[B

    return-void

    nop

    :array_0
    .array-data 1
        0x42t
        0x50t
        0x45t
        0x45t
    .end array-data

    :array_1
    .array-data 1
        -0x39t
        -0x2bt
        -0x19t
        -0x18t
        -0x27t
        -0x1at
        0x0t
        -0x44t
        -0x2bt
        -0x20t
        -0x20t
        -0x1t
        0x0t
        0x0t
        0x4t
        0x0t
    .end array-data

    :array_2
    .array-data 1
        -0x34t
        -0x2bt
        -0x1at
        -0x27t
        0x0t
        -0x43t
        -0x2bt
        -0x1et
        -0x28t
        -0x13t
        -0x1t
        0x0t
        0x0t
        0x0t
        0x65t
        0x0t
    .end array-data
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V
    .locals 0

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 55
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->input:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;

    .line 56
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    .line 57
    return-void

    .line 54
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "TRE game input and memory client are required."

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private awaitCloseChange(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;I)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;
    .locals 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 238
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    move/from16 v2, p2

    int-to-long v2, v2

    const-wide/32 v4, 0xf4240

    mul-long/2addr v2, v4

    add-long/2addr v0, v2

    .line 239
    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;

    sget-object v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;->UNKNOWN:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-direct {v2, v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;-><init>(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;I)V

    .line 240
    nop

    .line 241
    nop

    .line 242
    const-wide/16 v6, 0x0

    move-object v3, v4

    move v10, v5

    move-wide v8, v6

    .line 243
    :goto_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v11

    cmp-long v11, v11, v0

    if-gez v11, :cond_6

    .line 244
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->snapshot()Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;

    move-result-object v11

    .line 245
    iget-object v12, v11, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->scene:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    sget-object v13, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;->UNKNOWN:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    if-ne v12, v13, :cond_0

    .line 246
    nop

    .line 247
    nop

    .line 248
    move v10, v5

    move-wide v8, v6

    goto :goto_0

    .line 250
    :cond_0
    nop

    .line 251
    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->scene:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    move-object/from16 v12, p1

    iget-object v13, v12, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->scene:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    if-eq v2, v13, :cond_5

    .line 252
    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->scene:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    sget-object v13, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;->FIELD:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    if-ne v2, v13, :cond_3

    .line 253
    cmp-long v2, v8, v6

    if-nez v2, :cond_1

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v8

    .line 254
    :cond_1
    add-int/lit8 v10, v10, 0x1

    const/16 v2, 0x8

    if-lt v10, v2, :cond_2

    .line 255
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    sub-long/2addr v2, v8

    const-wide/32 v13, 0xaba9500

    cmp-long v2, v2, v13

    if-ltz v2, :cond_2

    return-object v11

    .line 256
    :cond_2
    nop

    .line 257
    move-object v3, v4

    move-object v2, v11

    goto :goto_0

    .line 259
    :cond_3
    nop

    .line 260
    nop

    .line 261
    if-eqz v3, :cond_4

    iget-object v2, v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->scene:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    iget-object v8, v11, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->scene:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    if-ne v2, v8, :cond_4

    iget-wide v2, v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->callback2:J

    iget-wide v8, v11, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->callback2:J

    cmp-long v2, v2, v8

    if-nez v2, :cond_4

    .line 262
    return-object v11

    .line 263
    :cond_4
    move-object v3, v11

    goto :goto_1

    .line 265
    :cond_5
    nop

    .line 266
    nop

    .line 267
    move-object v3, v4

    .line 269
    :goto_1
    move v10, v5

    move-wide v8, v6

    move-object v2, v11

    goto :goto_0

    .line 270
    :cond_6
    return-object v2
.end method

.method private awaitField(I)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 128
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    int-to-long v2, p1

    const-wide/32 v4, 0xf4240

    mul-long/2addr v2, v4

    add-long/2addr v0, v2

    .line 129
    nop

    .line 130
    nop

    .line 131
    new-instance p1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;

    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;->UNKNOWN:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct {p1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;-><init>(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;I)V

    const-wide/16 v2, 0x0

    move-wide v5, v2

    move v7, v4

    .line 132
    :cond_0
    :goto_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v8

    cmp-long v8, v8, v0

    if-gez v8, :cond_3

    .line 133
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->snapshot()Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;

    move-result-object p1

    .line 134
    iget-object v8, p1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->scene:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    sget-object v9, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;->FIELD:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    if-ne v8, v9, :cond_2

    .line 135
    cmp-long v8, v5, v2

    if-nez v8, :cond_1

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v5

    .line 136
    :cond_1
    add-int/lit8 v7, v7, 0x1

    const/16 v8, 0x8

    if-lt v7, v8, :cond_0

    .line 137
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v8

    sub-long/2addr v8, v5

    const-wide/32 v10, 0xaba9500

    cmp-long v8, v8, v10

    if-ltz v8, :cond_0

    return-object p1

    .line 139
    :cond_2
    nop

    .line 140
    move-wide v5, v2

    move v7, v4

    goto :goto_0

    .line 143
    :cond_3
    return-object p1
.end method

.method private awaitStart(I)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 201
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    int-to-long v2, p1

    const-wide/32 v4, 0xf4240

    mul-long/2addr v2, v4

    add-long/2addr v0, v2

    .line 202
    new-instance p1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;

    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;->UNKNOWN:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct {p1, v2, v3, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;-><init>(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;I)V

    .line 203
    :cond_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    cmp-long v2, v2, v0

    if-gez v2, :cond_3

    .line 204
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->snapshot()Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;

    move-result-object p1

    .line 205
    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->scene:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    sget-object v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;->START:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    if-ne v2, v3, :cond_1

    return-object p1

    .line 206
    :cond_1
    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->scene:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    sget-object v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;->BAG:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    if-eq v2, v3, :cond_2

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->scene:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    sget-object v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;->PARTY:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    if-eq v2, v3, :cond_2

    iget-object v2, p1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->scene:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    sget-object v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;->SUMMARY:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    if-ne v2, v3, :cond_0

    .line 207
    :cond_2
    return-object p1

    .line 209
    :cond_3
    return-object p1
.end method

.method private awaitTarget(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;II)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 213
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    int-to-long v2, p3

    const-wide/32 v4, 0xf4240

    mul-long/2addr v2, v4

    add-long/2addr v0, v2

    .line 214
    new-instance p3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;

    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;->UNKNOWN:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct {p3, v2, v4, v3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;-><init>(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;I)V

    .line 215
    move-object v2, v4

    .line 216
    :goto_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v5

    cmp-long v3, v5, v0

    if-gez v3, :cond_4

    .line 217
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->snapshot()Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;

    move-result-object p3

    .line 218
    invoke-static {p1, p3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->readyForTarget(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 219
    if-eqz v2, :cond_0

    iget-wide v2, v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->callback2:J

    iget-wide v5, p3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->callback2:J

    cmp-long v2, v2, v5

    if-nez v2, :cond_0

    return-object p3

    .line 220
    :cond_0
    nop

    .line 221
    move-object v2, p3

    goto :goto_0

    .line 223
    :cond_1
    nop

    .line 224
    iget-object v2, p3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->scene:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    sget-object v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;->START:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    if-ne v2, v3, :cond_2

    iget-object v2, p3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->start:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;->cursorY:I

    if-eq v2, p2, :cond_2

    return-object p3

    .line 225
    :cond_2
    iget-object v2, p3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->scene:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    sget-object v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;->UNKNOWN:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    if-eq v2, v3, :cond_3

    iget-object v2, p3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->scene:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    sget-object v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;->FIELD:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    if-eq v2, v3, :cond_3

    iget-object v2, p3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->scene:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    sget-object v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;->START:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    if-eq v2, v3, :cond_3

    iget-object v2, p3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->scene:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    .line 226
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->scene(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    move-result-object v3

    if-eq v2, v3, :cond_3

    return-object p3

    .line 216
    :cond_3
    move-object v2, v4

    goto :goto_0

    .line 228
    :cond_4
    return-object p3
.end method

.method private static menuHash([I)I
    .locals 4

    .line 299
    nop

    .line 300
    const/4 v0, 0x1

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x88

    if-ge v1, v2, :cond_1

    .line 301
    const/16 v2, 0x70

    :goto_1
    const/16 v3, 0xef

    if-ge v2, v3, :cond_0

    mul-int/lit8 v0, v0, 0x1f

    mul-int/lit16 v3, v1, 0xf0

    add-int/2addr v3, v2

    aget v3, p0, v3

    add-int/2addr v0, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 300
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 302
    :cond_1
    return v0
.end method

.method private moveCursor(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;II)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 182
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/4 v2, 0x2

    const/4 v3, 0x0

    if-ge v1, v2, :cond_7

    .line 183
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->input:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;

    invoke-virtual {v2, p2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->press(I)Z

    move-result v2

    if-nez v2, :cond_0

    new-instance p1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;

    sget-object p2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;->UNKNOWN:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    invoke-direct {p1, p2, v3, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;-><init>(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;I)V

    return-object p1

    .line 184
    :cond_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    const-wide/32 v4, 0x35a4e900

    add-long/2addr v2, v4

    .line 185
    move-object v4, p1

    .line 186
    :cond_1
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v5

    cmp-long v5, v5, v2

    if-gez v5, :cond_4

    .line 187
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->snapshot()Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;

    move-result-object v4

    .line 188
    iget-object v5, v4, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->scene:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    sget-object v6, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;->START:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    if-ne v5, v6, :cond_2

    iget-object v5, v4, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->start:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;->cursorY:I

    if-ne v5, p3, :cond_2

    return-object v4

    .line 189
    :cond_2
    iget-object v5, v4, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->scene:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    sget-object v6, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;->UNKNOWN:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    if-eq v5, v6, :cond_1

    iget-object v5, v4, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->scene:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    sget-object v6, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;->START:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    if-ne v5, v6, :cond_3

    iget-object v5, v4, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->start:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;->cursorY:I

    iget-object v6, p1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->start:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;

    iget v6, v6, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;->cursorY:I

    if-eq v5, v6, :cond_1

    .line 190
    :cond_3
    return-object v4

    .line 194
    :cond_4
    iget-object v2, v4, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->scene:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    sget-object v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;->START:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    if-ne v2, v3, :cond_6

    iget-object v2, v4, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->start:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;->cursorY:I

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->start:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;->cursorY:I

    if-eq v2, v3, :cond_5

    goto :goto_1

    .line 182
    :cond_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 195
    :cond_6
    :goto_1
    return-object v4

    .line 197
    :cond_7
    new-instance p1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;

    sget-object p2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;->UNKNOWN:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    invoke-direct {p1, p2, v3, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;-><init>(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;I)V

    return-object p1
.end method

.method private static pocketTitleHash([I)I
    .locals 4

    .line 306
    nop

    .line 307
    const/4 v0, 0x1

    const/16 v1, 0x9

    :goto_0
    const/16 v2, 0x18

    if-ge v1, v2, :cond_1

    .line 308
    const/16 v2, 0x20

    :goto_1
    const/16 v3, 0x60

    if-ge v2, v3, :cond_0

    mul-int/lit8 v0, v0, 0x1f

    mul-int/lit16 v3, v1, 0xf0

    add-int/2addr v3, v2

    aget v3, p0, v3

    add-int/2addr v0, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 307
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 309
    :cond_1
    return v0
.end method

.method private static readyForTarget(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;)Z
    .locals 3

    .line 232
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->scene:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->scene(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    move-result-object v1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    return v2

    .line 233
    :cond_0
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;->BAG:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;

    if-ne p0, v0, :cond_1

    iget-wide p0, p1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->callback2:J

    const-wide/32 v0, 0x81f7311

    cmp-long p0, p0, v0

    if-nez p0, :cond_2

    :cond_1
    const/4 v2, 0x1

    :cond_2
    return v2
.end method

.method private static scene(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;
    .locals 1

    .line 313
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;->BAG:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;

    if-ne p0, v0, :cond_0

    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;->BAG:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    goto :goto_0

    :cond_0
    sget-object p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;->PARTY:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    :goto_0
    return-object p0
.end method

.method private snapshot()Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;
    .locals 11

    .line 274
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector;->callback2(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)J

    move-result-wide v0

    .line 275
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame;->capture(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;

    move-result-object v2

    .line 276
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector;->callback2(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)J

    move-result-wide v9

    .line 277
    const/4 v3, 0x0

    const/4 v4, 0x0

    if-eqz v2, :cond_8

    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;->isMode0()Z

    move-result v5

    if-eqz v5, :cond_8

    const-wide/16 v5, 0x0

    cmp-long v5, v0, v5

    if-eqz v5, :cond_8

    cmp-long v0, v0, v9

    if-eqz v0, :cond_0

    goto/16 :goto_0

    .line 279
    :cond_0
    invoke-static {v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame;->renderArgb(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;)[I

    move-result-object v0

    .line 280
    if-nez v0, :cond_1

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;

    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;->UNKNOWN:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    invoke-direct {v0, v1, v4, v3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;-><init>(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;I)V

    return-object v0

    .line 281
    :cond_1
    nop

    .line 282
    invoke-static {v2, v9, v10, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector;->detect(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoLiveFrame$Frame;J[I)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    move-result-object v1

    .line 283
    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->BAG:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    if-ne v1, v2, :cond_2

    .line 284
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;

    sget-object v5, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;->BAG:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->menuHash([I)I

    move-result v7

    .line 285
    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->pocketTitleHash([I)I

    move-result v8

    const/4 v6, 0x0

    move-object v4, v1

    invoke-direct/range {v4 .. v10}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;-><init>(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;IIJ)V

    .line 284
    return-object v1

    .line 286
    :cond_2
    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->PARTY:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    if-ne v1, v2, :cond_3

    .line 287
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;

    sget-object v5, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;->PARTY:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->menuHash([I)I

    move-result v7

    const/4 v8, 0x0

    const/4 v6, 0x0

    move-object v4, v1

    invoke-direct/range {v4 .. v10}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;-><init>(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;IIJ)V

    return-object v1

    .line 288
    :cond_3
    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;->SUMMARY:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    if-ne v1, v2, :cond_4

    .line 289
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;

    sget-object v5, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;->SUMMARY:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->menuHash([I)I

    move-result v7

    const/4 v8, 0x0

    const/4 v6, 0x0

    move-object v4, v1

    invoke-direct/range {v4 .. v10}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;-><init>(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;IIJ)V

    return-object v1

    .line 290
    :cond_4
    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels;->detect([I)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;

    move-result-object v1

    .line 291
    if-eqz v1, :cond_5

    new-instance v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;

    sget-object v3, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;->START:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->menuHash([I)I

    move-result v0

    invoke-direct {v2, v3, v1, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;-><init>(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;I)V

    return-object v2

    .line 292
    :cond_5
    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels;->panelSuspected([I)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 293
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;

    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;->UNKNOWN:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    invoke-direct {v0, v1, v4, v3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;-><init>(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;I)V

    return-object v0

    .line 294
    :cond_6
    const-wide/32 v0, 0x80bb7ed

    cmp-long v0, v9, v0

    if-nez v0, :cond_7

    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;

    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;->FIELD:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    invoke-direct {v0, v1, v4, v3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;-><init>(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;I)V

    return-object v0

    .line 295
    :cond_7
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;

    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;->UNKNOWN:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    invoke-direct {v0, v1, v4, v3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;-><init>(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;I)V

    return-object v0

    .line 278
    :cond_8
    :goto_0
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;

    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;->UNKNOWN:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    invoke-direct {v0, v1, v4, v3}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;-><init>(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;I)V

    return-object v0
.end method

.method private unwindFailedOpen(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 110
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->snapshot()Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;

    move-result-object v0

    .line 111
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->scene:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;->UNKNOWN:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    if-ne v1, v2, :cond_0

    const/16 v0, 0x320

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->awaitStart(I)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;

    move-result-object v0

    .line 112
    :cond_0
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->scene:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;->FIELD:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    if-ne v1, v2, :cond_1

    return-void

    .line 113
    :cond_1
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->scene:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    sget-object v2, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;->START:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    if-ne v1, v2, :cond_3

    .line 114
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->input:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;

    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->press(I)Z

    move-result p1

    if-eqz p1, :cond_2

    const/16 p1, 0x5dc

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->awaitField(I)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;

    move-result-object p1

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->scene:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;->FIELD:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    if-ne p1, v0, :cond_2

    .line 116
    return-void

    .line 115
    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "TRE Start menu remains open after launch failed."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 118
    :cond_3
    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->scene:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->scene(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    move-result-object v1

    if-ne v0, v1, :cond_5

    .line 119
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->owned:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;

    .line 120
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->closeOwned()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 122
    return-void

    .line 121
    :cond_4
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "TRE native menu remains open after launch failed."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 124
    :cond_5
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "TRE menu changed while launch was incomplete."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private verifyRom()V
    .locals 8

    .line 318
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v1, 0x80000ac

    const/4 v3, 0x4

    invoke-virtual {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v0

    .line 319
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v4, 0x80001c4

    invoke-virtual {v1, v4, v5, v3}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v1

    .line 320
    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v3, 0x8c835a0

    const/16 v5, 0x10

    invoke-virtual {v2, v3, v4, v5}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v2

    .line 321
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-wide/32 v6, 0x8c8464c

    invoke-virtual {v3, v6, v7, v5}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v3

    .line 322
    sget-object v4, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->GAME_CODE:[B

    invoke-static {v0, v4}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->word([B)I

    move-result v0

    const v1, 0x8c834f0

    if-ne v0, v1, :cond_0

    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->MASTER_BALL:[B

    .line 323
    invoke-static {v2, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->RARE_CANDY:[B

    invoke-static {v3, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 326
    return-void

    .line 324
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "This TRE cartridge layout is unavailable."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static word([B)I
    .locals 3

    .line 329
    const/4 v0, 0x0

    if-eqz p0, :cond_1

    array-length v1, p0

    const/4 v2, 0x4

    if-ge v1, v2, :cond_0

    goto :goto_0

    .line 330
    :cond_0
    aget-byte v0, p0, v0

    and-int/lit16 v0, v0, 0xff

    const/4 v1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    const/4 v1, 0x2

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    const/4 v1, 0x3

    aget-byte p0, p0, v1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x18

    or-int/2addr p0, v0

    return p0

    .line 329
    :cond_1
    :goto_0
    return v0
.end method


# virtual methods
.method public declared-synchronized closeOwned()Z
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    monitor-enter p0

    .line 148
    :try_start_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->owned:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    monitor-exit p0

    return v1

    .line 149
    :cond_0
    :try_start_1
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->verifyRom()V

    .line 150
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->snapshot()Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;

    move-result-object v0

    .line 151
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/16 v4, 0x8

    if-ge v3, v4, :cond_9

    .line 152
    if-lez v3, :cond_1

    .line 153
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->snapshot()Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;

    move-result-object v4

    .line 154
    iget-object v5, v4, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->scene:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    sget-object v6, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;->UNKNOWN:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    if-eq v5, v6, :cond_1

    move-object v0, v4

    .line 156
    :cond_1
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->scene:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    sget-object v5, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;->FIELD:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    if-ne v4, v5, :cond_3

    .line 157
    const/16 v0, 0x258

    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->awaitField(I)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;

    move-result-object v0

    .line 158
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->scene:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    sget-object v5, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;->FIELD:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    if-ne v4, v5, :cond_2

    .line 159
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->owned:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 160
    monitor-exit p0

    return v1

    .line 162
    :cond_2
    nop

    .line 164
    :cond_3
    :try_start_2
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->scene:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    sget-object v5, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;->START:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    if-eq v4, v5, :cond_4

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->scene:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    sget-object v5, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;->BAG:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    if-eq v4, v5, :cond_4

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->scene:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    sget-object v5, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;->PARTY:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    if-eq v4, v5, :cond_4

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->scene:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    sget-object v5, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;->SUMMARY:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eq v4, v5, :cond_4

    .line 166
    monitor-exit p0

    return v2

    .line 167
    :cond_4
    :try_start_3
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->scene:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    sget-object v5, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;->BAG:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    if-ne v4, v5, :cond_5

    iget-wide v4, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->callback2:J

    const-wide/32 v6, 0x81f7311

    cmp-long v4, v4, v6

    if-eqz v4, :cond_5

    .line 168
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;->BAG:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;

    const/16 v4, 0x578

    invoke-direct {p0, v0, v2, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->awaitTarget(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;II)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;

    move-result-object v0

    .line 169
    sget-object v4, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;->BAG:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;

    invoke-static {v4, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->readyForTarget(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;)Z

    move-result v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-nez v4, :cond_5

    monitor-exit p0

    return v2

    .line 171
    :cond_5
    :try_start_4
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->input:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;

    const/4 v5, 0x2

    invoke-virtual {v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->press(I)Z

    move-result v4
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-nez v4, :cond_6

    monitor-exit p0

    return v2

    .line 172
    :cond_6
    const/16 v4, 0x708

    :try_start_5
    invoke-direct {p0, v0, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->awaitCloseChange(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;I)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;

    move-result-object v4

    .line 173
    iget-object v5, v4, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->scene:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    sget-object v6, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;->UNKNOWN:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    if-eq v5, v6, :cond_8

    iget-object v5, v4, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->scene:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    sget-object v6, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;->BAG:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    if-ne v5, v6, :cond_7

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->scene:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    sget-object v6, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;->BAG:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    if-ne v5, v6, :cond_7

    iget v5, v4, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->pocketTitleHash:I

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->pocketTitleHash:I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    if-eq v5, v0, :cond_7

    goto :goto_1

    .line 176
    :cond_7
    nop

    .line 151
    add-int/lit8 v3, v3, 0x1

    move-object v0, v4

    goto/16 :goto_0

    .line 175
    :cond_8
    :goto_1
    monitor-exit p0

    return v2

    .line 178
    :cond_9
    monitor-exit p0

    return v2

    .line 147
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public isOwned()Z
    .locals 1

    .line 59
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->owned:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public declared-synchronized open(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;)Z
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    monitor-enter p0

    .line 64
    if-eqz p1, :cond_21

    .line 65
    :try_start_0
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->verifyRom()V

    .line 66
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->snapshot()Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;

    move-result-object v0

    .line 67
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->owned:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_2

    .line 68
    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->scene:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->scene(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    move-result-object v1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->owned:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-ne v0, p1, :cond_0

    monitor-exit p0

    return v2

    .line 69
    :cond_0
    :try_start_1
    invoke-virtual {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->closeOwned()Z

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-nez v0, :cond_1

    monitor-exit p0

    return v3

    .line 70
    :cond_1
    :try_start_2
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->snapshot()Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;

    move-result-object v0

    .line 73
    :cond_2
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->scene:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->scene(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    move-result-object v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-ne v1, v4, :cond_3

    monitor-exit p0

    return v2

    .line 74
    :cond_3
    :try_start_3
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->scene:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    sget-object v4, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;->FIELD:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    if-eq v1, v4, :cond_4

    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->scene:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    sget-object v4, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;->START:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-eq v1, v4, :cond_4

    monitor-exit p0

    return v3

    .line 76
    :cond_4
    :try_start_4
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->scene:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    sget-object v4, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;->FIELD:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    if-ne v1, v4, :cond_7

    .line 77
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->input:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->press(I)Z

    move-result v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-nez v0, :cond_6

    .line 105
    :try_start_5
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->owned:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;

    if-nez v0, :cond_5

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->unwindFailedOpen(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 77
    :cond_5
    monitor-exit p0

    return v3

    .line 78
    :cond_6
    const/16 v0, 0x514

    :try_start_6
    invoke-direct {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->awaitStart(I)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;

    move-result-object v0

    .line 80
    :cond_7
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->scene:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    sget-object v4, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;->START:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    if-eq v1, v4, :cond_9

    .line 105
    :try_start_7
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->owned:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;

    if-nez v0, :cond_8

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->unwindFailedOpen(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 80
    :cond_8
    monitor-exit p0

    return v3

    .line 82
    :cond_9
    move v1, v3

    :goto_0
    const/4 v4, 0x7

    if-ge v1, v4, :cond_13

    .line 83
    :try_start_8
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->start:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;

    sget-object v5, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;->BAG:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;

    if-ne p1, v5, :cond_a

    move v5, v2

    goto :goto_1

    :cond_a
    move v5, v3

    :goto_1
    invoke-virtual {v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;->stepsTo(Z)I

    move-result v4
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 84
    const/high16 v5, -0x80000000

    if-ne v4, v5, :cond_c

    .line 105
    :try_start_9
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->owned:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;

    if-nez v0, :cond_b

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->unwindFailedOpen(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    .line 84
    :cond_b
    monitor-exit p0

    return v3

    .line 85
    :cond_c
    if-nez v4, :cond_d

    goto :goto_5

    .line 86
    :cond_d
    if-gez v4, :cond_e

    const/16 v5, 0x40

    goto :goto_2

    :cond_e
    const/16 v5, 0x80

    .line 87
    :goto_2
    :try_start_a
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->start:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;

    iget v6, v6, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;->cursorY:I

    if-gez v4, :cond_f

    const/16 v4, -0x10

    goto :goto_3

    :cond_f
    const/16 v4, 0x10

    :goto_3
    add-int/2addr v6, v4

    .line 88
    invoke-direct {p0, v0, v5, v6}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->moveCursor(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;II)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;

    move-result-object v0

    .line 89
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->scene:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    sget-object v5, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;->START:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    if-ne v4, v5, :cond_11

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->start:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;->cursorY:I
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    if-eq v4, v6, :cond_10

    goto :goto_4

    .line 82
    :cond_10
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 105
    :cond_11
    :goto_4
    :try_start_b
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->owned:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;

    if-nez v0, :cond_12

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->unwindFailedOpen(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    .line 89
    :cond_12
    monitor-exit p0

    return v3

    .line 91
    :cond_13
    :goto_5
    :try_start_c
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->start:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;

    sget-object v4, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;->BAG:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;

    if-ne p1, v4, :cond_14

    move v4, v2

    goto :goto_6

    :cond_14
    move v4, v3

    :goto_6
    invoke-virtual {v1, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;->stepsTo(Z)I

    move-result v1
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_0

    if-eqz v1, :cond_16

    .line 105
    :try_start_d
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->owned:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;

    if-nez v0, :cond_15

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->unwindFailedOpen(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;)V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_1

    .line 91
    :cond_15
    monitor-exit p0

    return v3

    .line 92
    :cond_16
    move v1, v3

    :goto_7
    const/4 v4, 0x2

    if-ge v1, v4, :cond_1e

    .line 93
    :try_start_e
    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->input:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;

    invoke-virtual {v4, v2}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoGameInput;->press(I)Z

    move-result v4
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_0

    if-nez v4, :cond_18

    .line 105
    :try_start_f
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->owned:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;

    if-nez v0, :cond_17

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->unwindFailedOpen(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;)V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_1

    .line 93
    :cond_17
    monitor-exit p0

    return v3

    .line 94
    :cond_18
    :try_start_10
    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->start:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;->cursorY:I

    const/16 v5, 0x9c4

    invoke-direct {p0, p1, v4, v5}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->awaitTarget(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;II)Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;

    move-result-object v4

    .line 95
    invoke-static {p1, v4}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->readyForTarget(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;)Z

    move-result v5

    if-eqz v5, :cond_1a

    .line 96
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->owned:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_0

    .line 97
    nop

    .line 105
    :try_start_11
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->owned:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;

    if-nez v0, :cond_19

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->unwindFailedOpen(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;)V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_1

    .line 97
    :cond_19
    monitor-exit p0

    return v2

    .line 99
    :cond_1a
    :try_start_12
    iget-object v5, v4, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->scene:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    sget-object v6, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;->START:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Scene;

    if-ne v5, v6, :cond_1c

    iget-object v5, v4, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->start:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;->cursorY:I

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Snapshot;->start:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoStartMenuPixels$State;->cursorY:I
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_0

    if-eq v5, v0, :cond_1b

    goto :goto_8

    .line 101
    :cond_1b
    nop

    .line 92
    add-int/lit8 v1, v1, 0x1

    move-object v0, v4

    goto :goto_7

    .line 100
    :cond_1c
    :goto_8
    nop

    .line 105
    :try_start_13
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->owned:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;

    if-nez v0, :cond_1d

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->unwindFailedOpen(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;)V
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_1

    .line 100
    :cond_1d
    monitor-exit p0

    return v3

    .line 103
    :cond_1e
    nop

    .line 105
    :try_start_14
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->owned:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;

    if-nez v0, :cond_1f

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->unwindFailedOpen(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;)V
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_1

    .line 103
    :cond_1f
    monitor-exit p0

    return v3

    .line 105
    :catchall_0
    move-exception v0

    :try_start_15
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->owned:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;

    if-nez v1, :cond_20

    invoke-direct {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->unwindFailedOpen(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;)V

    .line 106
    :cond_20
    throw v0

    .line 63
    :catchall_1
    move-exception p1

    goto :goto_9

    .line 64
    :cond_21
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "TRE menu target is required."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_1

    .line 63
    :goto_9
    monitor-exit p0

    throw p1
.end method

.method public ownedTarget()Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher;->owned:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMenuLauncher$Target;

    return-object v0
.end method
