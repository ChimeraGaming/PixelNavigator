.class public final Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;
.super Ljava/lang/Object;
.source "PrecursorState.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Memory;,
        Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;,
        Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Pose;,
        Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;,
        Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;,
        Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$ActorProcess;
    }
.end annotation


# static fields
.field private static final ACTOR_LINKS_OFFSET:I = 0x118

.field private static final ACTOR_LINKS_TYPE:I = 0x678534

.field private static final ACTOR_LINK_BYTES:I = 0x40

.field private static final ANIMATION_GROUP:I = 0x38

.field private static final ANIMATION_NAME:I = 0x4

.field private static final BLUE_VENT_TYPE:I = 0x8b1a14

.field private static final BOOT:[B

.field private static final CAMERA_FORWARD:I = 0x2afb70

.field private static final CONTROL_QUATERNION:I = 0x20

.field private static final CRATE_INACTIVE:I = 0x15

.field private static final ECOVENT_TYPE:I = 0x7824b4

.field private static final ECO_PICKUP_INACTIVE:I = 0xc

.field private static final ENTITY_COMPLETE:I = 0x40

.field private static final FACT_INFO_TYPE:I = 0x64cc44

.field private static final FALSE:I = 0x149e04

.field private static final FUEL_CELL_PICKUP_TYPE:I = 0x6

.field private static final FUEL_CELL_TYPE:I = 0x782414

.field private static final GAME:I = 0x14a1fc

.field private static final GAME_TYPE:I = 0x148c4c

.field private static final JOINT_ANIMATION_TYPE:I = 0x640474

.field private static final JOINT_CONTROL_TYPE:I = 0x643d24

.field private static final LEVEL_BYTES:I = 0x120

.field private static final LEVEL_TYPE:I = 0x149f9c

.field private static final MAX_REWARD_CHILDREN:I = 0x10

.field private static final MOOD_AMBIENT:I = 0x13c

.field private static final MOOD_CONTEXT:I = 0x147e3c

.field private static final MOOD_CONTEXT_TYPE:I = 0x63fa44

.field private static final ORB_FLAG_DEAD:I = 0x4

.field private static final ORB_FLAG_SAVED_DATA:I = 0x20

.field private static final PARTICLE_TIMER:I = 0x143eac

.field private static final PERM_TYPE:I = 0x14c9dc

.field private static final PLAY:I = 0x149234

.field private static final PROCESS_BROTHER:I = 0xc

.field private static final PROCESS_CHILD:I = 0x10

.field private static final PROCESS_ENTITY:I = 0x30

.field private static final PROCESS_FACT:I = 0x8c

.field private static final PROCESS_PARENT:I = 0x8

.field private static final PROCESS_ROOT:I = 0x6c

.field private static final PROCESS_SKELETON:I = 0x78

.field private static final PROCESS_STATE:I = 0x34

.field private static final RAM_SIZE:I = 0x2000000

.field private static final ROOT_TRANSLATION:I = 0xc

.field private static final SYMBOL_NAMES:I = 0xff38

.field private static final TARGET:I = 0x14fa24

.field private static final TARGET_TYPE:I = 0x14a9dc

.field private static final TASKS:I = 0x74

.field private static final TASK_BYTES:I = 0x750

.field private static final TASK_PERIOD_NANOS:J = 0x3f940abL

.field private static final TIME_OF_DAY:I = 0x14a5c4

.field private static final TIME_OF_DAY_HOUR:I = 0x8c

.field private static final TIME_OF_DAY_TYPE:I = 0x63fd14

.field private static final VENT_BLOCKED:I = 0x8afef4

.field private static final VENT_PICKUP:I = 0x8afec4

.field private static final VENT_SHOW_PARTICLES:I = 0xac

.field private static final VENT_WAIT:I = 0x8aff24


# instance fields
.field private animationGroup:I

.field private animationName:Ljava/lang/String;

.field private clockHour:F

.field private clockProcess:I

.field private clockReference:I

.field private control:I

.field private cutscene:I

.field private game:I

.field private lastOrbs:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;

.field private level:I

.field private light:I

.field private final memory:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Memory;

.field private moodContext:I

.field private nextMoodRead:J

.field private orbActorTable:I

.field private orbTotal:I

.field private orbsAt:J

.field private perm:I

.field private scene:Ljava/lang/String;

.field private signatureAt:J

.field private skeleton:I

.field private stringPointer:I

.field private symbol:I

.field private target:I

.field private taskFlags:[B

.field private taskFlagsAt:J

.field private tasks:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 74
    const/16 v0, 0x20

    new-array v0, v0, [B

    fill-array-data v0, :array_0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->BOOT:[B

    return-void

    :array_0
    .array-data 1
        0x0t
        0x0t
        0x0t
        0x0t
        0x13t
        0x0t
        0x2t
        0x3ct
        0x14t
        0x0t
        0x3t
        0x3ct
        -0x80t
        0x70t
        0x42t
        0x24t
        0x18t
        -0x3t
        0x63t
        0x24t
        0x0t
        0x0t
        0x40t
        0x7ct
        0x2bt
        0x8t
        0x43t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
    .end array-data
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Memory;)V
    .locals 1

    .line 96
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 88
    const/high16 v0, 0x7fc00000    # Float.NaN

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->clockHour:F

    .line 90
    const v0, 0xffffff

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->light:I

    .line 92
    const/4 v0, -0x1

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->orbTotal:I

    .line 97
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->memory:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Memory;

    .line 98
    return-void
.end method

.method private static actor(I[BI)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;
    .locals 4

    .line 593
    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->number([BI)F

    move-result v0

    const/high16 v1, 0x45800000    # 4096.0f

    div-float/2addr v0, v1

    add-int/lit8 v2, p2, 0x4

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->number([BI)F

    move-result v2

    div-float/2addr v2, v1

    .line 594
    add-int/lit8 v3, p2, 0x8

    invoke-static {p1, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->number([BI)F

    move-result v3

    div-float/2addr v3, v1

    .line 595
    add-int/lit8 p2, p2, 0xc

    invoke-static {p1, p2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result p1

    const/high16 p2, 0x3f800000    # 1.0f

    if-ne p1, p2, :cond_1

    invoke-static {v0}, Ljava/lang/Float;->isFinite(F)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-static {v2}, Ljava/lang/Float;->isFinite(F)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-static {v3}, Ljava/lang/Float;->isFinite(F)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 596
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const p2, 0x461c4000    # 10000.0f

    cmpl-float p1, p1, p2

    if-gtz p1, :cond_1

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpl-float p1, p1, p2

    if-gtz p1, :cond_1

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpl-float p1, p1, p2

    if-lez p1, :cond_0

    goto :goto_0

    .line 597
    :cond_0
    new-instance p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;

    invoke-direct {p1, p0, v0, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;-><init>(IFFF)V

    return-object p1

    .line 596
    :cond_1
    :goto_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static address(II)I
    .locals 0

    .line 636
    add-int/lit8 p0, p0, -0x4

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->pointer(II)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static ambient([BI)I
    .locals 4

    .line 276
    nop

    .line 277
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/4 v2, 0x3

    if-ge v0, v2, :cond_2

    .line 278
    mul-int/lit8 v2, v0, 0x4

    add-int/2addr v2, p1

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->number([BI)F

    move-result v2

    .line 279
    invoke-static {v2}, Ljava/lang/Float;->isFinite(F)Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 v3, 0x0

    cmpg-float v3, v2, v3

    if-ltz v3, :cond_1

    const/high16 v3, 0x40800000    # 4.0f

    cmpl-float v3, v2, v3

    if-lez v3, :cond_0

    goto :goto_1

    .line 281
    :cond_0
    const v3, 0x3f47ae14    # 0.78f

    mul-float/2addr v2, v3

    const v3, 0x3e8f5c29    # 0.28f

    add-float/2addr v2, v3

    const/high16 v3, 0x42000000    # 32.0f

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/16 v3, 0x20

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 282
    shl-int/lit8 v1, v1, 0x8

    int-to-float v2, v2

    const/high16 v3, 0x40ff0000    # 7.96875f

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    or-int/2addr v1, v2

    .line 277
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 279
    :cond_1
    :goto_1
    const p0, 0xffffff

    return p0

    .line 284
    :cond_2
    return v1
.end method

.method private static cameraYaw([B)F
    .locals 5

    .line 315
    array-length v0, p0

    const/16 v1, 0x10

    const/high16 v2, 0x7fc00000    # Float.NaN

    if-ne v0, v1, :cond_3

    const/16 v0, 0xc

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 316
    :cond_0
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->number([BI)F

    move-result v0

    const/4 v1, 0x4

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->number([BI)F

    move-result v1

    const/16 v3, 0x8

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->number([BI)F

    move-result p0

    .line 317
    mul-float v3, v0, v0

    mul-float v4, p0, p0

    add-float/2addr v3, v4

    .line 318
    mul-float/2addr v1, v1

    add-float/2addr v1, v3

    .line 319
    const v4, 0x3c23d70a    # 0.01f

    cmpl-float v3, v3, v4

    if-lez v3, :cond_2

    const v3, 0x3f7ae148    # 0.98f

    cmpl-float v3, v1, v3

    if-lez v3, :cond_2

    const v3, 0x3f828f5c    # 1.02f

    cmpg-float v1, v1, v3

    if-ltz v1, :cond_1

    goto :goto_0

    .line 320
    :cond_1
    neg-float v0, v0

    float-to-double v0, v0

    neg-float p0, p0

    float-to-double v2, p0

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v0

    double-to-float p0, v0

    return p0

    .line 319
    :cond_2
    :goto_0
    return v2

    .line 315
    :cond_3
    :goto_1
    return v2
.end method

.method static facingYaw([B)F
    .locals 7

    .line 302
    array-length v0, p0

    const/16 v1, 0x30

    const/high16 v2, 0x7fc00000    # Float.NaN

    if-ge v0, v1, :cond_0

    return v2

    .line 303
    :cond_0
    const/16 v0, 0x20

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->number([BI)F

    move-result v0

    const/16 v1, 0x24

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->number([BI)F

    move-result v1

    .line 304
    const/16 v3, 0x28

    invoke-static {p0, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->number([BI)F

    move-result v3

    const/16 v4, 0x2c

    invoke-static {p0, v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->number([BI)F

    move-result p0

    .line 305
    mul-float v4, v0, v0

    mul-float v5, v1, v1

    add-float/2addr v4, v5

    mul-float v5, v3, v3

    add-float/2addr v5, v4

    mul-float v6, p0, p0

    add-float/2addr v5, v6

    .line 306
    const v6, 0x3f7ae148    # 0.98f

    cmpl-float v6, v5, v6

    if-lez v6, :cond_3

    const v6, 0x3f828f5c    # 1.02f

    cmpg-float v6, v5, v6

    if-ltz v6, :cond_1

    goto :goto_1

    .line 308
    :cond_1
    mul-float/2addr v0, v3

    mul-float/2addr v1, p0

    add-float/2addr v0, v1

    const/high16 p0, 0x40000000    # 2.0f

    mul-float/2addr v0, p0

    .line 309
    mul-float/2addr v4, p0

    sub-float/2addr v5, v4

    .line 310
    mul-float p0, v0, v0

    mul-float v1, v5, v5

    add-float/2addr p0, v1

    const v1, 0x3a83126f    # 0.001f

    cmpg-float p0, p0, v1

    if-gez p0, :cond_2

    goto :goto_0

    .line 311
    :cond_2
    float-to-double v0, v0

    float-to-double v2, v5

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v0

    double-to-float v2, v0

    .line 310
    :goto_0
    return v2

    .line 306
    :cond_3
    :goto_1
    return v2
.end method

.method private static hasType([BI)Z
    .locals 3

    .line 652
    array-length v0, p0

    const/4 v1, 0x4

    const/4 v2, 0x0

    if-lt v0, v1, :cond_0

    invoke-static {p0, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result p0

    if-ne p0, p1, :cond_0

    const/4 v2, 0x1

    :cond_0
    return v2
.end method

.method private static length(II)I
    .locals 0

    .line 640
    add-int/lit8 p0, p0, -0x4

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->pointer(II)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    :goto_0
    return p1
.end method

.method static lightAtHour(IF)I
    .locals 4

    .line 243
    invoke-static {p1}, Ljava/lang/Float;->isFinite(F)Z

    move-result v0

    if-nez v0, :cond_0

    return p0

    .line 244
    :cond_0
    const/high16 v0, 0x40b00000    # 5.5f

    sub-float v0, p1, v0

    const/high16 v1, 0x40200000    # 2.5f

    div-float/2addr v0, v1

    const/high16 v1, 0x41a40000    # 20.5f

    sub-float/2addr v1, p1

    const/high16 p1, 0x40400000    # 3.0f

    div-float/2addr v1, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 245
    mul-float v1, v0, v0

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v0, v2

    sub-float/2addr p1, v0

    mul-float/2addr v1, p1

    .line 246
    nop

    .line 247
    const/4 p1, 0x0

    const/16 v0, 0x10

    :goto_0
    if-ltz v0, :cond_1

    .line 248
    shr-int v2, p0, v0

    and-int/lit16 v2, v2, 0xff

    .line 249
    shl-int/lit8 p1, p1, 0x8

    int-to-float v3, v2

    rsub-int v2, v2, 0xff

    int-to-float v2, v2

    mul-float/2addr v2, v1

    add-float/2addr v3, v2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v2

    or-int/2addr p1, v2

    .line 247
    add-int/lit8 v0, v0, -0x8

    goto :goto_0

    .line 251
    :cond_1
    return p1
.end method

.method private static number([BI)F
    .locals 0

    .line 671
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p0

    return p0
.end method

.method private static pointer(II)Z
    .locals 1

    .line 644
    const/high16 v0, 0x100000

    if-lt p0, v0, :cond_0

    const/high16 v0, 0x2000000

    sub-int/2addr v0, p1

    if-gt p0, v0, :cond_0

    and-int/lit8 p0, p0, 0x3

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private pose([B)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Pose;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 255
    const v0, 0x643d24

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->hasType([BI)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_9

    const/16 v0, 0x18

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v0

    const/4 v2, 0x1

    if-ge v0, v2, :cond_0

    goto/16 :goto_4

    .line 256
    :cond_0
    const/16 v0, 0x3c

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v0

    .line 257
    const/16 v2, 0x40

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->number([BI)F

    move-result p1

    .line 258
    add-int/lit8 v2, v0, -0x4

    const/16 v3, 0xc

    invoke-static {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->pointer(II)Z

    move-result v4

    if-eqz v4, :cond_8

    invoke-static {p1}, Ljava/lang/Float;->isFinite(F)Z

    move-result v4

    if-eqz v4, :cond_8

    const/4 v4, 0x0

    cmpg-float v4, p1, v4

    if-ltz v4, :cond_8

    const/high16 v4, 0x46000000    # 8192.0f

    cmpl-float v4, p1, v4

    if-lez v4, :cond_1

    goto/16 :goto_3

    .line 259
    :cond_1
    iget v4, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->animationGroup:I

    if-eq v0, v4, :cond_6

    .line 260
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->animationGroup:I

    .line 261
    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->animationName:Ljava/lang/String;

    .line 262
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->memory:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Memory;

    filled-new-array {v2}, [I

    move-result-object v2

    filled-new-array {v3}, [I

    move-result-object v3

    invoke-interface {v0, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Memory;->readMany([I[I)[[B

    move-result-object v0

    const/4 v2, 0x0

    aget-object v0, v0, v2

    .line 263
    const v3, 0x640474

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->hasType([BI)Z

    move-result v3

    if-nez v3, :cond_2

    return-object v1

    .line 264
    :cond_2
    const/16 v3, 0x8

    invoke-static {v0, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v0

    .line 265
    const/16 v4, 0x44

    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->pointer(II)Z

    move-result v5

    if-nez v5, :cond_3

    return-object v1

    .line 266
    :cond_3
    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->memory:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Memory;

    filled-new-array {v0}, [I

    move-result-object v0

    filled-new-array {v4}, [I

    move-result-object v4

    invoke-interface {v5, v0, v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Memory;->readMany([I[I)[[B

    move-result-object v0

    aget-object v0, v0, v2

    .line 267
    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v2

    .line 268
    if-lt v2, v3, :cond_5

    const/16 v3, 0x3f

    if-gt v2, v3, :cond_5

    add-int/lit8 v3, v2, 0x4

    aget-byte v3, v0, v3

    if-eqz v3, :cond_4

    goto :goto_0

    .line 269
    :cond_4
    new-instance v3, Ljava/lang/String;

    sget-object v4, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    const/4 v5, 0x4

    invoke-direct {v3, v0, v5, v2, v4}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    .line 270
    const-string v0, "eichar-"

    invoke-virtual {v3, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    iput-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->animationName:Ljava/lang/String;

    goto :goto_1

    .line 268
    :cond_5
    :goto_0
    return-object v1

    .line 272
    :cond_6
    :goto_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->animationName:Ljava/lang/String;

    if-nez v0, :cond_7

    goto :goto_2

    :cond_7
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Pose;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->animationName:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-direct {v1, v0, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Pose;-><init>(Ljava/lang/String;I)V

    :goto_2
    return-object v1

    .line 258
    :cond_8
    :goto_3
    return-object v1

    .line 255
    :cond_9
    :goto_4
    return-object v1
.end method

.method private static processPointer(II)Z
    .locals 1

    .line 544
    const/high16 v0, 0x150000

    if-le p0, v0, :cond_0

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->pointer(II)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private readClock([B)V
    .locals 3

    .line 230
    array-length v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x4

    if-ne v0, v2, :cond_1

    .line 231
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->clockReference:I

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->pointer(II)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->clockProcess:I

    goto :goto_0

    .line 232
    :cond_0
    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->clockReference:I

    goto :goto_0

    .line 233
    :cond_1
    const v0, 0x63fd14

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->hasType([BI)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 234
    const/16 v0, 0x90

    invoke-static {p1, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->number([BI)F

    move-result p1

    .line 235
    invoke-static {p1}, Ljava/lang/Float;->isFinite(F)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_2

    const/high16 v0, 0x41c00000    # 24.0f

    cmpg-float v0, p1, v0

    if-gez v0, :cond_2

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->clockHour:F

    .line 236
    :cond_2
    goto :goto_0

    .line 237
    :cond_3
    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->clockProcess:I

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->clockReference:I

    .line 238
    const/high16 p1, 0x7fc00000    # Float.NaN

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->clockHour:F

    .line 240
    :goto_0
    return-void
.end method

.method private sceneName(I)Ljava/lang/String;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 621
    const v0, 0x143000

    const/4 v1, 0x0

    if-lt p1, v0, :cond_a

    const v0, 0x156000

    if-gt p1, v0, :cond_a

    and-int/lit8 v0, p1, 0x3

    if-eqz v0, :cond_0

    goto/16 :goto_3

    .line 622
    :cond_0
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->symbol:I

    const/16 v2, 0x20

    const/4 v3, 0x0

    const/4 v4, 0x4

    if-ne p1, v0, :cond_1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->stringPointer:I

    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->pointer(II)Z

    move-result v0

    if-nez v0, :cond_2

    .line 623
    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->memory:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Memory;

    const v5, 0xff38

    add-int/2addr p1, v5

    filled-new-array {p1}, [I

    move-result-object p1

    filled-new-array {v4}, [I

    move-result-object v5

    invoke-interface {v0, p1, v5}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Memory;->readMany([I[I)[[B

    move-result-object p1

    aget-object p1, p1, v3

    invoke-static {p1, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->stringPointer:I

    .line 624
    :cond_2
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->stringPointer:I

    invoke-static {p1, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->pointer(II)Z

    move-result p1

    if-nez p1, :cond_3

    return-object v1

    .line 625
    :cond_3
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->memory:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Memory;

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->stringPointer:I

    filled-new-array {v0}, [I

    move-result-object v0

    filled-new-array {v2}, [I

    move-result-object v2

    invoke-interface {p1, v0, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Memory;->readMany([I[I)[[B

    move-result-object p1

    aget-object p1, p1, v3

    .line 626
    invoke-static {p1, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v0

    .line 627
    const/4 v2, 0x1

    if-lt v0, v2, :cond_9

    const/16 v2, 0x1a

    if-gt v0, v2, :cond_9

    add-int/lit8 v2, v0, 0x4

    aget-byte v3, p1, v2

    if-eqz v3, :cond_4

    goto :goto_2

    .line 628
    :cond_4
    move v3, v4

    :goto_0
    if-ge v3, v2, :cond_8

    .line 629
    aget-byte v5, p1, v3

    .line 630
    const/16 v6, 0x61

    if-lt v5, v6, :cond_5

    const/16 v6, 0x7a

    if-le v5, v6, :cond_6

    :cond_5
    const/16 v6, 0x30

    if-lt v5, v6, :cond_7

    const/16 v6, 0x39

    if-le v5, v6, :cond_6

    goto :goto_1

    .line 628
    :cond_6
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 630
    :cond_7
    :goto_1
    return-object v1

    .line 632
    :cond_8
    new-instance v1, Ljava/lang/String;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v1, p1, v4, v0, v2}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    return-object v1

    .line 627
    :cond_9
    :goto_2
    return-object v1

    .line 621
    :cond_a
    :goto_3
    return-object v1
.end method

.method private static typeValue(I)I
    .locals 1

    .line 656
    sparse-switch p0, :sswitch_data_0

    .line 661
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Unknown native type"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 660
    :sswitch_0
    const p0, 0x6784f4

    return p0

    .line 657
    :sswitch_1
    const p0, 0x66c224

    return p0

    .line 659
    :sswitch_2
    const p0, 0x2ae404

    return p0

    .line 658
    :sswitch_3
    const p0, 0x642ef4

    return p0

    nop

    :sswitch_data_0
    .sparse-switch
        0x148c4c -> :sswitch_3
        0x149f9c -> :sswitch_2
        0x14a9dc -> :sswitch_1
        0x14c9dc -> :sswitch_0
    .end sparse-switch
.end method

.method private static typed([BI)Z
    .locals 0

    .line 648
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->typeValue(I)I

    move-result p1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->hasType([BI)Z

    move-result p0

    return p0
.end method

.method private static word([BI)I
    .locals 2

    .line 666
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    add-int/lit8 v1, p1, 0x2

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    shl-int/lit8 p0, p0, 0x18

    or-int/2addr p0, v0

    return p0
.end method


# virtual methods
.method public read()Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 101
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->read(Z)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    move-result-object v0

    return-object v0
.end method

.method read(Z)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 105
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->read(ZZ)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    move-result-object p1

    return-object p1
.end method

.method read(ZZ)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 109
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->read(ZZZZ)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    move-result-object p1

    return-object p1
.end method

.method read(ZZZZ)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;
    .locals 37
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 113
    move-object/from16 v0, p0

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    .line 114
    iget-wide v3, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->signatureAt:J

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    const/4 v4, 0x5

    const/4 v7, 0x3

    const/4 v8, 0x2

    const/4 v9, 0x6

    const/4 v10, 0x1

    const/4 v12, 0x0

    const/4 v13, 0x4

    if-eqz v3, :cond_0

    iget-wide v14, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->signatureAt:J

    sub-long v14, v1, v14

    const-wide/32 v16, 0x77359400

    cmp-long v3, v14, v16

    if-ltz v3, :cond_2

    .line 115
    :cond_0
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->memory:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Memory;

    new-array v14, v9, [I

    fill-array-data v14, :array_0

    new-array v15, v9, [I

    fill-array-data v15, :array_1

    invoke-interface {v3, v14, v15}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Memory;->readMany([I[I)[[B

    move-result-object v3

    .line 118
    sget-object v14, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->BOOT:[B

    aget-object v15, v3, v12

    invoke-static {v14, v15}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v14

    if-eqz v14, :cond_33

    aget-object v14, v3, v10

    invoke-static {v14, v12}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v14

    invoke-static {v14, v13}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->pointer(II)Z

    move-result v14

    if-eqz v14, :cond_33

    aget-object v14, v3, v8

    .line 119
    invoke-static {v14, v12}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v14

    invoke-static {v14, v13}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->pointer(II)Z

    move-result v14

    if-eqz v14, :cond_33

    aget-object v14, v3, v7

    invoke-static {v14, v12}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v14

    invoke-static {v14, v13}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->pointer(II)Z

    move-result v14

    if-eqz v14, :cond_33

    aget-object v14, v3, v13

    .line 120
    invoke-static {v14, v12}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v14

    invoke-static {v14, v13}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->pointer(II)Z

    move-result v14

    if-nez v14, :cond_1

    goto/16 :goto_1b

    .line 124
    :cond_1
    aget-object v3, v3, v4

    invoke-static {v3, v12}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v3

    iput v3, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->cutscene:I

    .line 125
    iput-wide v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->signatureAt:J

    .line 127
    :cond_2
    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->target:I

    sub-int/2addr v3, v13

    const/16 v14, 0x1e0

    invoke-static {v3, v14}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->pointer(II)Z

    move-result v3

    const/16 v15, 0x6c

    if-eqz v3, :cond_3

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->game:I

    sub-int/2addr v3, v13

    invoke-static {v3, v15}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->pointer(II)Z

    move-result v3

    if-nez v3, :cond_4

    .line 128
    :cond_3
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->memory:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Memory;

    const v11, 0x14fa24

    const v9, 0x14a1fc

    filled-new-array {v11, v9}, [I

    move-result-object v9

    filled-new-array {v13, v13}, [I

    move-result-object v11

    invoke-interface {v3, v9, v11}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Memory;->readMany([I[I)[[B

    move-result-object v3

    .line 129
    aget-object v9, v3, v12

    invoke-static {v9, v12}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v9

    iput v9, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->target:I

    .line 130
    aget-object v3, v3, v10

    invoke-static {v3, v12}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v3

    iput v3, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->game:I

    .line 131
    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->target:I

    sub-int/2addr v3, v13

    invoke-static {v3, v14}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->pointer(II)Z

    move-result v3

    if-eqz v3, :cond_32

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->game:I

    sub-int/2addr v3, v13

    invoke-static {v3, v15}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->pointer(II)Z

    move-result v3

    if-nez v3, :cond_4

    const/4 v1, 0x0

    goto/16 :goto_1a

    .line 133
    :cond_4
    iget-wide v14, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->taskFlagsAt:J

    cmp-long v11, v14, v5

    if-eqz v11, :cond_6

    iget-wide v14, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->taskFlagsAt:J

    sub-long v14, v1, v14

    const-wide/32 v18, 0x3f940ab

    cmp-long v11, v14, v18

    if-ltz v11, :cond_5

    goto :goto_0

    :cond_5
    move v11, v12

    goto :goto_1

    :cond_6
    :goto_0
    move v11, v10

    .line 134
    :goto_1
    add-int/lit8 v14, p1, 0x6

    .line 135
    if-eqz p3, :cond_7

    const/16 v15, 0x30

    goto :goto_2

    :cond_7
    const/16 v15, 0x20

    .line 136
    :goto_2
    const/16 v3, 0xc

    new-array v3, v3, [I

    const v19, 0x14fa24

    aput v19, v3, v12

    const v19, 0x14a1fc

    aput v19, v3, v10

    iget v9, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->target:I

    sub-int/2addr v9, v13

    aput v9, v3, v8

    iget v9, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->game:I

    sub-int/2addr v9, v13

    aput v9, v3, v7

    iget v9, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->control:I

    invoke-static {v9, v15}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->address(II)I

    move-result v9

    aput v9, v3, v13

    iget v9, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->level:I

    const/16 v5, 0x120

    invoke-static {v9, v5}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->address(II)I

    move-result v5

    aput v5, v3, v4

    .line 137
    const/16 v5, 0x750

    if-eqz p1, :cond_8

    const v6, 0x2afb70

    goto :goto_3

    :cond_8
    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->tasks:I

    invoke-static {v6, v5}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->address(II)I

    move-result v6

    :goto_3
    const/4 v9, 0x6

    aput v6, v3, v9

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->tasks:I

    invoke-static {v6, v5}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->address(II)I

    move-result v6

    const/4 v9, 0x7

    aput v6, v3, v9

    const v6, 0x143eac

    const/16 v9, 0x8

    aput v6, v3, v9

    const/16 v6, 0x9

    aput v12, v3, v6

    const/16 v6, 0xa

    aput v12, v3, v6

    const/16 v6, 0xb

    aput v12, v3, v6

    .line 138
    const/16 v6, 0xc

    new-array v6, v6, [I

    aput v13, v6, v12

    aput v13, v6, v10

    const/16 v18, 0x1e0

    aput v18, v6, v8

    const/16 v18, 0x6c

    aput v18, v6, v7

    iget v7, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->control:I

    invoke-static {v7, v15}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->length(II)I

    move-result v7

    aput v7, v6, v13

    iget v7, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->level:I

    const/16 v8, 0x120

    invoke-static {v7, v8}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->length(II)I

    move-result v7

    aput v7, v6, v4

    .line 139
    if-eqz p1, :cond_9

    const/16 v8, 0x10

    goto :goto_4

    :cond_9
    iget v8, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->tasks:I

    invoke-static {v8, v5}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->length(II)I

    move-result v8

    :goto_4
    const/16 v17, 0x6

    aput v8, v6, v17

    iget v8, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->tasks:I

    invoke-static {v8, v5}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->length(II)I

    move-result v8

    const/16 v20, 0x7

    aput v8, v6, v20

    aput v13, v6, v9

    const/16 v8, 0x9

    aput v12, v6, v8

    const/16 v8, 0xa

    aput v12, v6, v8

    const/16 v8, 0xb

    aput v12, v6, v8

    .line 140
    add-int v8, v14, v11

    .line 141
    const/16 v20, -0x1

    if-nez p2, :cond_b

    const-string v9, "training"

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->scene:Ljava/lang/String;

    invoke-virtual {v9, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_a

    goto :goto_5

    :cond_a
    move v5, v8

    move/from16 v8, v20

    goto :goto_6

    :cond_b
    :goto_5
    add-int/lit8 v5, v8, 0x1

    .line 142
    :goto_6
    if-ltz v8, :cond_c

    .line 143
    const v9, 0x143eac

    aput v9, v3, v8

    .line 144
    aput v13, v6, v8

    .line 146
    :cond_c
    if-eqz p3, :cond_d

    iget v9, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->skeleton:I

    sub-int/2addr v9, v13

    const/16 v7, 0x40

    invoke-static {v9, v7}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->pointer(II)Z

    move-result v7

    if-eqz v7, :cond_d

    add-int/lit8 v7, v5, 0x1

    goto :goto_7

    :cond_d
    move v7, v5

    move/from16 v5, v20

    .line 147
    :goto_7
    if-ltz v5, :cond_e

    .line 148
    iget v9, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->skeleton:I

    sub-int/2addr v9, v13

    aput v9, v3, v5

    .line 149
    const/16 v9, 0x44

    aput v9, v6, v5

    .line 151
    :cond_e
    if-eqz p4, :cond_f

    move/from16 p2, v5

    iget-wide v4, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->nextMoodRead:J

    cmp-long v4, v1, v4

    if-ltz v4, :cond_10

    add-int/lit8 v4, v7, 0x1

    goto :goto_8

    :cond_f
    move/from16 p2, v5

    :cond_10
    move v4, v7

    move/from16 v7, v20

    .line 152
    :goto_8
    if-ltz v7, :cond_13

    .line 153
    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->moodContext:I

    sub-int/2addr v5, v13

    const/16 v9, 0x150

    invoke-static {v5, v9}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->pointer(II)Z

    move-result v5

    if-eqz v5, :cond_11

    .line 154
    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->moodContext:I

    sub-int/2addr v5, v13

    goto :goto_9

    :cond_11
    const v5, 0x147e3c

    :goto_9
    aput v5, v3, v7

    .line 155
    aget v5, v3, v7

    const v9, 0x147e3c

    if-ne v5, v9, :cond_12

    move v5, v13

    goto :goto_a

    :cond_12
    const/16 v5, 0x150

    :goto_a
    aput v5, v6, v7

    .line 157
    :cond_13
    if-ltz v7, :cond_14

    add-int/lit8 v5, v4, 0x1

    goto :goto_b

    :cond_14
    move v5, v4

    move/from16 v4, v20

    .line 158
    :goto_b
    if-ltz v4, :cond_17

    .line 159
    iget v9, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->clockProcess:I

    sub-int/2addr v9, v13

    const/16 v10, 0x94

    invoke-static {v9, v10}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->pointer(II)Z

    move-result v9

    if-eqz v9, :cond_15

    .line 160
    iget v9, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->clockProcess:I

    sub-int/2addr v9, v13

    aput v9, v3, v4

    .line 161
    const/16 v9, 0x94

    aput v9, v6, v4

    goto :goto_d

    .line 163
    :cond_15
    iget v9, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->clockReference:I

    invoke-static {v9, v13}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->pointer(II)Z

    move-result v9

    if-eqz v9, :cond_16

    iget v9, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->clockReference:I

    goto :goto_c

    :cond_16
    const v9, 0x14a5c4

    :goto_c
    aput v9, v3, v4

    .line 164
    aput v13, v6, v4

    .line 167
    :cond_17
    :goto_d
    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->memory:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Memory;

    invoke-static {v3, v5}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v3

    invoke-static {v6, v5}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v5

    invoke-interface {v9, v3, v5}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Memory;->readMany([I[I)[[B

    move-result-object v3

    .line 168
    aget-object v5, v3, v12

    invoke-static {v5, v12}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v5

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->target:I

    if-ne v5, v6, :cond_31

    const/4 v5, 0x1

    aget-object v5, v3, v5

    invoke-static {v5, v12}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v5

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->game:I

    if-eq v5, v6, :cond_18

    const/4 v1, 0x0

    goto/16 :goto_19

    .line 172
    :cond_18
    const/4 v5, 0x2

    aget-object v5, v3, v5

    const/4 v6, 0x3

    aget-object v6, v3, v6

    .line 173
    const v9, 0x14a9dc

    invoke-static {v5, v9}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->typed([BI)Z

    move-result v9

    if-eqz v9, :cond_30

    const v9, 0x148c4c

    invoke-static {v6, v9}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->typed([BI)Z

    move-result v9

    if-eqz v9, :cond_30

    invoke-static {v6, v13}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v9

    const v10, 0x149234

    if-ne v9, v10, :cond_30

    .line 174
    const/16 v9, 0xb8

    invoke-static {v5, v9}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v9

    iget v10, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->game:I

    if-ne v9, v10, :cond_2f

    const/16 v9, 0x38

    invoke-static {v5, v9}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v9

    iget v10, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->cutscene:I

    if-ne v9, v10, :cond_19

    const/4 v1, 0x0

    goto/16 :goto_18

    .line 175
    :cond_19
    const/16 v9, 0x70

    invoke-static {v5, v9}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v9

    const/16 v10, 0x1dc

    invoke-static {v5, v10}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v10

    .line 176
    const/16 v12, 0x68

    invoke-static {v6, v12}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v12

    const/16 v13, 0x64

    invoke-static {v6, v13}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v13

    .line 177
    move/from16 v21, v8

    iget v8, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->control:I

    if-ne v9, v8, :cond_2e

    iget v8, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->level:I

    if-ne v10, v8, :cond_2e

    iget v8, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->tasks:I

    if-ne v12, v8, :cond_2e

    iget v8, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->perm:I

    if-eq v13, v8, :cond_1a

    goto/16 :goto_17

    .line 186
    :cond_1a
    const/4 v8, 0x4

    aget-object v9, v3, v8

    const/4 v8, 0x5

    aget-object v8, v3, v8

    .line 187
    array-length v10, v9

    if-ne v10, v15, :cond_2d

    const/4 v10, 0x0

    invoke-static {v9, v10}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v12

    const v10, 0x6648b4

    if-ne v12, v10, :cond_2d

    const v10, 0x149f9c

    invoke-static {v8, v10}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->typed([BI)Z

    move-result v10

    if-nez v10, :cond_1b

    const/4 v1, 0x0

    goto/16 :goto_16

    .line 188
    :cond_1b
    const/4 v10, 0x4

    invoke-static {v8, v10}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v12

    .line 189
    iget v10, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->symbol:I

    if-ne v12, v10, :cond_1c

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->scene:Ljava/lang/String;

    if-nez v10, :cond_1d

    .line 190
    :cond_1c
    invoke-direct {v0, v12}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->sceneName(I)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->scene:Ljava/lang/String;

    .line 191
    iput v12, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->symbol:I

    .line 193
    :cond_1d
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->scene:Ljava/lang/String;

    if-eqz v10, :cond_2c

    const-string v10, "title"

    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->scene:Ljava/lang/String;

    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_1e

    const/4 v1, 0x0

    goto/16 :goto_15

    .line 194
    :cond_1e
    const/16 v10, 0x10

    invoke-static {v9, v10}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->number([BI)F

    move-result v12

    const/high16 v10, 0x45800000    # 4096.0f

    div-float v24, v12, v10

    const/16 v12, 0x14

    invoke-static {v9, v12}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->number([BI)F

    move-result v12

    div-float v25, v12, v10

    const/16 v12, 0x18

    invoke-static {v9, v12}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->number([BI)F

    move-result v12

    div-float v26, v12, v10

    .line 195
    invoke-static/range {v24 .. v24}, Ljava/lang/Float;->isFinite(F)Z

    move-result v10

    if-eqz v10, :cond_2b

    invoke-static/range {v25 .. v25}, Ljava/lang/Float;->isFinite(F)Z

    move-result v10

    if-eqz v10, :cond_2b

    invoke-static/range {v26 .. v26}, Ljava/lang/Float;->isFinite(F)Z

    move-result v10

    if-eqz v10, :cond_2b

    .line 196
    invoke-static/range {v24 .. v24}, Ljava/lang/Math;->abs(F)F

    move-result v10

    const v12, 0x461c4000    # 10000.0f

    cmpl-float v10, v10, v12

    if-gtz v10, :cond_2b

    invoke-static/range {v25 .. v25}, Ljava/lang/Math;->abs(F)F

    move-result v10

    cmpl-float v10, v10, v12

    if-gtz v10, :cond_2b

    invoke-static/range {v26 .. v26}, Ljava/lang/Math;->abs(F)F

    move-result v10

    cmpl-float v10, v10, v12

    if-gtz v10, :cond_2b

    .line 197
    const/16 v10, 0x1c

    invoke-static {v9, v10}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v10

    const/high16 v12, 0x3f800000    # 1.0f

    if-eq v10, v12, :cond_1f

    goto/16 :goto_14

    .line 198
    :cond_1f
    const/16 v10, 0x18

    invoke-static {v6, v10}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->number([BI)F

    move-result v10

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v29

    .line 199
    const/16 v10, 0x10

    new-array v12, v10, [I

    .line 200
    const/4 v13, 0x0

    :goto_e
    if-ge v13, v10, :cond_20

    add-int/lit8 v15, v13, 0x1c

    aget-byte v15, v6, v15

    and-int/lit16 v15, v15, 0xff

    aput v15, v12, v13

    add-int/lit8 v13, v13, 0x1

    goto :goto_e

    .line 201
    :cond_20
    if-eqz v11, :cond_22

    .line 202
    aget-object v6, v3, v14

    .line 203
    nop

    .line 204
    array-length v10, v6

    const/16 v11, 0x750

    if-ne v10, v11, :cond_21

    .line 203
    const v10, 0x14c9dc

    invoke-static {v6, v10}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->typed([BI)Z

    move-result v10

    if-eqz v10, :cond_21

    .line 204
    const/4 v10, 0x4

    invoke-static {v6, v10}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v11

    const/16 v10, 0x74

    if-ne v11, v10, :cond_21

    const/16 v10, 0x8

    invoke-static {v6, v10}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v10

    const/16 v11, 0x74

    if-ne v10, v11, :cond_21

    goto :goto_f

    :cond_21
    const/4 v6, 0x0

    :goto_f
    iput-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->taskFlags:[B

    .line 205
    iput-wide v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->taskFlagsAt:J

    .line 207
    :cond_22
    const/16 v6, 0x7c

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v5

    .line 208
    if-ltz p2, :cond_23

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->skeleton:I

    if-ne v5, v6, :cond_23

    aget-object v6, v3, p2

    invoke-direct {v0, v6}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->pose([B)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Pose;

    move-result-object v11

    move-object/from16 v34, v11

    goto :goto_10

    :cond_23
    const/16 v34, 0x0

    .line 209
    :goto_10
    iput v5, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->skeleton:I

    .line 210
    if-ltz v7, :cond_26

    .line 211
    aget-object v5, v3, v7

    .line 212
    array-length v6, v5

    const/4 v7, 0x4

    if-ne v6, v7, :cond_24

    const/4 v1, 0x0

    invoke-static {v5, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v2

    iput v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->moodContext:I

    goto :goto_11

    .line 213
    :cond_24
    const v6, 0x63fa44

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->hasType([BI)Z

    move-result v6

    if-eqz v6, :cond_25

    .line 214
    const/16 v6, 0x140

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->ambient([BI)I

    move-result v5

    iput v5, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->light:I

    .line 215
    const-wide/32 v5, 0xee6b280

    add-long/2addr v1, v5

    iput-wide v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->nextMoodRead:J

    goto :goto_11

    .line 217
    :cond_25
    const/4 v5, 0x0

    iput v5, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->moodContext:I

    .line 218
    const v5, 0xffffff

    iput v5, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->light:I

    .line 219
    const-wide/32 v5, 0xee6b280

    add-long/2addr v1, v5

    iput-wide v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->nextMoodRead:J

    .line 222
    :cond_26
    :goto_11
    if-ltz v4, :cond_27

    aget-object v1, v3, v4

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->readClock([B)V

    .line 223
    :cond_27
    if-ltz v21, :cond_28

    aget-object v1, v3, v21

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v20

    :cond_28
    move/from16 v33, v20

    .line 224
    new-instance v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;

    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->scene:Ljava/lang/String;

    iget-object v4, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->taskFlags:[B

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->level:I

    .line 225
    const/16 v6, 0x11c

    invoke-static {v8, v6}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v31

    if-eqz p1, :cond_29

    const/4 v6, 0x6

    aget-object v3, v3, v6

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->cameraYaw([B)F

    move-result v3

    goto :goto_12

    :cond_29
    const/high16 v3, 0x7fc00000    # Float.NaN

    :goto_12
    move/from16 v32, v3

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->light:I

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->clockHour:F

    .line 226
    invoke-static {v3, v6}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->lightAtHour(IF)I

    move-result v35

    if-eqz p3, :cond_2a

    invoke-static {v9}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->facingYaw([B)F

    move-result v3

    goto :goto_13

    :cond_2a
    const/high16 v3, 0x7fc00000    # Float.NaN

    :goto_13
    move/from16 v36, v3

    move-object/from16 v22, v1

    move-object/from16 v23, v2

    move-object/from16 v27, v12

    move-object/from16 v28, v4

    move/from16 v30, v5

    invoke-direct/range {v22 .. v36}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;-><init>(Ljava/lang/String;FFF[I[BIIIFILcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Pose;IF)V

    .line 224
    return-object v1

    .line 197
    :cond_2b
    :goto_14
    const/4 v1, 0x0

    return-object v1

    .line 193
    :cond_2c
    const/4 v1, 0x0

    :goto_15
    return-object v1

    .line 187
    :cond_2d
    const/4 v1, 0x0

    :goto_16
    return-object v1

    .line 178
    :cond_2e
    :goto_17
    iput v9, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->control:I

    .line 179
    iput v10, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->level:I

    .line 180
    iput v12, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->tasks:I

    .line 181
    iput v13, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->perm:I

    .line 182
    const-wide/16 v1, 0x0

    iput-wide v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->taskFlagsAt:J

    .line 183
    const/4 v1, 0x0

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->taskFlags:[B

    .line 184
    return-object v1

    .line 174
    :cond_2f
    const/4 v1, 0x0

    goto :goto_18

    .line 173
    :cond_30
    const/4 v1, 0x0

    .line 174
    :goto_18
    return-object v1

    .line 168
    :cond_31
    const/4 v1, 0x0

    .line 169
    :goto_19
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->reset()V

    .line 170
    return-object v1

    .line 131
    :cond_32
    const/4 v1, 0x0

    :goto_1a
    return-object v1

    .line 121
    :cond_33
    :goto_1b
    invoke-virtual/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->reset()V

    .line 122
    const/4 v1, 0x0

    return-object v1

    nop

    :array_0
    .array-data 4
        0x100004
        0x14a9dc
        0x148c4c
        0x149f9c
        0x14c9dc
        0x14ae6c
    .end array-data

    :array_1
    .array-data 4
        0x20
        0x4
        0x4
        0x4
        0x4
        0x4
    .end array-data
.end method

.method readActors(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;[I)Ljava/util/List;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;",
            "Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;",
            "[I)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 548
    array-length v0, p3

    if-eqz v0, :cond_13

    if-nez p2, :cond_0

    goto/16 :goto_c

    .line 549
    :cond_0
    array-length v0, p3

    new-array v0, v0, [I

    array-length v1, p3

    new-array v1, v1, [I

    .line 550
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    array-length v4, p3

    const/16 v5, 0x40

    const/4 v6, 0x1

    if-ge v3, v4, :cond_3

    .line 551
    invoke-static {p2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;->access$000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;)Ljava/util/Map;

    move-result-object v4

    aget v7, p3, v3

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v4, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    .line 552
    if-nez v4, :cond_1

    move v7, v2

    goto :goto_1

    :cond_1
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v7

    :goto_1
    aput v7, v0, v3

    .line 553
    if-nez v4, :cond_2

    move v5, v6

    :cond_2
    aput v5, v1, v3

    .line 550
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 555
    :cond_3
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->memory:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Memory;

    invoke-interface {p2, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Memory;->readMany([I[I)[[B

    move-result-object p2

    .line 556
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 557
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 558
    move v3, v2

    :goto_2
    array-length v4, p2

    const/16 v7, 0x3c

    const/16 v8, 0x10

    if-ge v3, v4, :cond_9

    .line 559
    aget-object v4, p2, v3

    .line 560
    array-length v9, v4

    if-ne v9, v5, :cond_8

    invoke-static {v4, v7}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v7

    aget v9, p3, v3

    if-ne v7, v9, :cond_8

    invoke-static {v4, v8}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v7

    iget v8, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->level:I

    if-ne v7, v8, :cond_8

    .line 561
    const/16 v7, 0x38

    invoke-static {v4, v7}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v7

    and-int/lit8 v7, v7, 0x5

    if-eqz v7, :cond_4

    goto :goto_4

    .line 562
    :cond_4
    const/16 v7, 0xc

    invoke-static {v4, v7}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v7

    .line 563
    const v8, 0x149e04

    if-eq v7, v8, :cond_6

    if-nez v7, :cond_5

    goto :goto_3

    .line 566
    :cond_5
    add-int/lit8 v8, v7, 0x30

    invoke-static {v8, v5}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->pointer(II)Z

    move-result v8

    if-eqz v8, :cond_7

    .line 567
    new-instance v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$ActorProcess;

    aget v9, p3, v3

    const/16 v10, 0x8

    invoke-static {v4, v10}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v4

    invoke-direct {v8, v9, v4, v7}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$ActorProcess;-><init>(III)V

    invoke-virtual {v1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 564
    :cond_6
    :goto_3
    aget v7, p3, v3

    const/16 v8, 0x20

    invoke-static {v7, v4, v8}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->actor(I[BI)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;

    move-result-object v4

    .line 565
    if-eqz v4, :cond_7

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 566
    :cond_7
    nop

    .line 558
    :cond_8
    :goto_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 570
    :cond_9
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_a

    return-object v0

    .line 571
    :cond_a
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p1

    new-array p1, p1, [I

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p2

    new-array p2, p2, [I

    .line 572
    move p3, v2

    :goto_5
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge p3, v3, :cond_b

    .line 573
    invoke-virtual {v1, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$ActorProcess;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$ActorProcess;->process:I

    add-int/lit8 v3, v3, 0x30

    aput v3, p1, p3

    .line 574
    aput v5, p2, p3

    .line 572
    add-int/lit8 p3, p3, 0x1

    goto :goto_5

    .line 576
    :cond_b
    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->memory:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Memory;

    invoke-interface {p3, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Memory;->readMany([I[I)[[B

    move-result-object p3

    .line 577
    move v3, v2

    :goto_6
    array-length v4, p3

    if-ge v3, v4, :cond_f

    .line 578
    aget-object v4, p3, v3

    invoke-static {v4, v7}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v4

    .line 579
    aget-object v5, p3, v3

    invoke-static {v5, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v5

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$ActorProcess;

    iget v9, v9, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$ActorProcess;->entity:I

    if-ne v5, v9, :cond_c

    add-int/lit8 v5, v4, 0xc

    invoke-static {v5, v8}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->pointer(II)Z

    move-result v5

    if-eqz v5, :cond_c

    move v5, v6

    goto :goto_7

    :cond_c
    move v5, v2

    .line 580
    :goto_7
    if-eqz v5, :cond_d

    add-int/lit8 v4, v4, 0xc

    goto :goto_8

    :cond_d
    move v4, v2

    :goto_8
    aput v4, p1, v3

    .line 581
    if-eqz v5, :cond_e

    move v4, v8

    goto :goto_9

    :cond_e
    move v4, v6

    :goto_9
    aput v4, p2, v3

    .line 577
    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    .line 583
    :cond_f
    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->memory:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Memory;

    invoke-interface {p3, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Memory;->readMany([I[I)[[B

    move-result-object p1

    .line 584
    move p2, v2

    :goto_a
    array-length p3, p1

    if-ge p2, p3, :cond_12

    .line 585
    aget-object p3, p1, p2

    array-length p3, p3

    if-eq p3, v8, :cond_10

    goto :goto_b

    .line 586
    :cond_10
    invoke-virtual {v1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$ActorProcess;

    iget p3, p3, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$ActorProcess;->id:I

    aget-object v3, p1, p2

    invoke-static {p3, v3, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->actor(I[BI)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;

    move-result-object p3

    .line 587
    if-eqz p3, :cond_11

    invoke-virtual {v0, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 584
    :cond_11
    :goto_b
    add-int/lit8 p2, p2, 0x1

    goto :goto_a

    .line 589
    :cond_12
    return-object v0

    .line 548
    :cond_13
    :goto_c
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method readBlueVentStates(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;[I)Ljava/util/Map;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;",
            "Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;",
            "[I)",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 455
    if-eqz p2, :cond_f

    array-length v0, p3

    if-nez v0, :cond_0

    goto/16 :goto_7

    .line 456
    :cond_0
    array-length v0, p3

    new-array v0, v0, [I

    array-length v1, p3

    new-array v1, v1, [I

    .line 457
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    array-length v4, p3

    const/16 v5, 0x40

    const/4 v6, 0x1

    if-ge v3, v4, :cond_3

    .line 458
    invoke-static {p2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;->access$000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;)Ljava/util/Map;

    move-result-object v4

    aget v7, p3, v3

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v4, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    .line 459
    if-nez v4, :cond_1

    move v7, v2

    goto :goto_1

    :cond_1
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v7

    :goto_1
    aput v7, v0, v3

    .line 460
    if-nez v4, :cond_2

    move v5, v6

    :cond_2
    aput v5, v1, v3

    .line 457
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 462
    :cond_3
    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->memory:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Memory;

    invoke-interface {p2, v0, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Memory;->readMany([I[I)[[B

    move-result-object p2

    .line 463
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 464
    nop

    .line 465
    move v4, v2

    :goto_2
    array-length v7, p2

    const v8, 0x149e04

    if-ge v4, v7, :cond_6

    .line 466
    aget-object v7, p2, v4

    .line 467
    array-length v9, v7

    if-ne v9, v5, :cond_5

    const/16 v9, 0x3c

    invoke-static {v7, v9}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v9

    aget v10, p3, v4

    if-ne v9, v10, :cond_5

    const/16 v9, 0x10

    invoke-static {v7, v9}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v9

    iget v10, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->level:I

    if-eq v9, v10, :cond_4

    goto :goto_3

    .line 468
    :cond_4
    const/16 v9, 0xc

    invoke-static {v7, v9}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v9

    .line 469
    if-eq v9, v8, :cond_5

    add-int/lit8 v8, v9, -0x4

    const/16 v10, 0xb4

    invoke-static {v8, v10}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->pointer(II)Z

    move-result v11

    if-eqz v11, :cond_5

    .line 470
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v11

    aput v8, v0, v11

    .line 471
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v8

    aput v10, v1, v8

    .line 472
    new-instance v8, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$ActorProcess;

    aget v10, p3, v4

    const/16 v11, 0x8

    invoke-static {v7, v11}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v7

    invoke-direct {v8, v10, v7, v9}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$ActorProcess;-><init>(III)V

    invoke-interface {v3, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 465
    :cond_5
    :goto_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 475
    :cond_6
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_7

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object p1

    return-object p1

    .line 476
    :cond_7
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->memory:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Memory;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result p2

    invoke-static {v0, p2}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object p2

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result p3

    invoke-static {v1, p3}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object p3

    invoke-interface {p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Memory;->readMany([I[I)[[B

    move-result-object p1

    .line 477
    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    .line 478
    move p3, v2

    :goto_4
    array-length v0, p1

    if-ge p3, v0, :cond_e

    .line 479
    aget-object v0, p1, p3

    .line 480
    invoke-interface {v3, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$ActorProcess;

    .line 481
    invoke-static {v0, v2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v4

    .line 482
    const v5, 0x7824b4

    if-eq v4, v5, :cond_8

    const v5, 0x8b1a14

    if-ne v4, v5, :cond_d

    :cond_8
    const/16 v4, 0x34

    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v4

    iget v5, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$ActorProcess;->entity:I

    if-eq v4, v5, :cond_9

    .line 483
    goto :goto_6

    .line 484
    :cond_9
    const/16 v4, 0x38

    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v4

    .line 485
    const v5, 0x8afef4

    if-ne v4, v5, :cond_a

    iget v0, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$ActorProcess;->id:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {p2, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_6

    .line 486
    :cond_a
    const v5, 0x8aff24

    if-eq v4, v5, :cond_b

    const v5, 0x8afec4

    if-ne v4, v5, :cond_d

    .line 487
    :cond_b
    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$ActorProcess;->id:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v4, 0xb0

    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v0

    if-eq v0, v8, :cond_c

    move v0, v6

    goto :goto_5

    :cond_c
    move v0, v2

    :goto_5
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p2, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 478
    :cond_d
    :goto_6
    add-int/lit8 p3, p3, 0x1

    goto :goto_4

    .line 489
    :cond_e
    return-object p2

    .line 455
    :cond_f
    :goto_7
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object p1

    return-object p1
.end method

.method readBrokenNearbyCrates(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;Ljava/util/List;)Ljava/util/Set;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;",
            "Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;",
            ">;)",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 431
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [I

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v1

    new-array v1, v1, [I

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v2

    new-array v2, v2, [I

    .line 432
    nop

    .line 433
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/16 v6, 0x10

    if-eqz v5, :cond_2

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;

    .line 434
    iget v7, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->x:F

    iget v8, v5, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;->x:F

    sub-float/2addr v7, v8

    iget v8, p1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->z:F

    iget v9, v5, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;->z:F

    sub-float/2addr v8, v9

    .line 435
    mul-float/2addr v7, v7

    mul-float/2addr v8, v8

    add-float/2addr v7, v8

    const/high16 v8, 0x44290000    # 676.0f

    cmpl-float v7, v7, v8

    if-lez v7, :cond_0

    goto :goto_0

    .line 436
    :cond_0
    invoke-static {p2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;->access$000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;)Ljava/util/Map;

    move-result-object v7

    iget v8, v5, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;->id:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v7, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    .line 437
    if-nez v7, :cond_1

    goto :goto_0

    .line 438
    :cond_1
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    add-int/lit8 v7, v7, 0x30

    aput v7, v0, v4

    .line 439
    aput v6, v1, v4

    .line 440
    add-int/lit8 v6, v4, 0x1

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;->id:I

    aput v5, v2, v4

    .line 441
    move v4, v6

    goto :goto_0

    .line 442
    :cond_2
    if-nez v4, :cond_3

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object p1

    return-object p1

    .line 443
    :cond_3
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->memory:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Memory;

    invoke-static {v0, v4}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object p2

    invoke-static {v1, v4}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object p3

    invoke-interface {p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Memory;->readMany([I[I)[[B

    move-result-object p1

    .line 444
    new-instance p2, Ljava/util/HashSet;

    invoke-direct {p2}, Ljava/util/HashSet;-><init>()V

    .line 445
    move p3, v3

    :goto_1
    if-ge p3, v4, :cond_6

    .line 446
    aget-object v0, p1, p3

    .line 447
    array-length v1, v0

    if-ne v1, v6, :cond_5

    const/16 v1, 0xc

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v1

    aget v5, v2, p3

    if-ne v1, v5, :cond_5

    .line 448
    const/16 v1, 0x8

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v1

    and-int/lit8 v1, v1, 0x15

    if-nez v1, :cond_4

    aget-byte v0, v0, v3

    and-int/lit16 v0, v0, 0xff

    if-eqz v0, :cond_5

    .line 449
    :cond_4
    aget v0, v2, p3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 445
    :cond_5
    add-int/lit8 p3, p3, 0x1

    goto :goto_1

    .line 451
    :cond_6
    return-object p2
.end method

.method readInactiveEco(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;[I)Ljava/util/Set;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;",
            "[I)",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 409
    if-eqz p1, :cond_6

    array-length v0, p2

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 410
    :cond_0
    array-length v0, p2

    new-array v0, v0, [I

    array-length v1, p2

    new-array v1, v1, [I

    array-length v2, p2

    new-array v2, v2, [I

    .line 411
    nop

    .line 412
    array-length v3, p2

    const/4 v4, 0x0

    move v5, v4

    move v6, v5

    :goto_0
    const/16 v7, 0x8

    if-ge v5, v3, :cond_2

    aget v8, p2, v5

    .line 413
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;->access$000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;)Ljava/util/Map;

    move-result-object v9

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v9, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    .line 414
    if-nez v9, :cond_1

    goto :goto_1

    .line 415
    :cond_1
    aput v8, v2, v6

    .line 416
    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v8

    add-int/lit8 v8, v8, 0x38

    aput v8, v0, v6

    .line 417
    add-int/lit8 v8, v6, 0x1

    aput v7, v1, v6

    move v6, v8

    .line 412
    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 419
    :cond_2
    if-nez v6, :cond_3

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object p1

    return-object p1

    .line 420
    :cond_3
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->memory:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Memory;

    invoke-static {v0, v6}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object p2

    invoke-static {v1, v6}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v0

    invoke-interface {p1, p2, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Memory;->readMany([I[I)[[B

    move-result-object p1

    .line 421
    new-instance p2, Ljava/util/HashSet;

    invoke-direct {p2}, Ljava/util/HashSet;-><init>()V

    .line 422
    move v0, v4

    :goto_2
    if-ge v0, v6, :cond_5

    .line 423
    aget-object v1, p1, v0

    .line 424
    array-length v3, v1

    if-ne v3, v7, :cond_4

    const/4 v3, 0x4

    invoke-static {v1, v3}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v3

    aget v5, v2, v0

    if-ne v3, v5, :cond_4

    invoke-static {v1, v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v1

    and-int/lit8 v1, v1, 0xc

    if-eqz v1, :cond_4

    .line 425
    aget v1, v2, v0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p2, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 422
    :cond_4
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 427
    :cond_5
    return-object p2

    .line 409
    :cond_6
    :goto_3
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object p1

    return-object p1
.end method

.method readOrbs(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;
    .locals 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 325
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    .line 326
    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->orbTotal:I

    iget v5, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->totalOrbs:I

    if-ne v4, v5, :cond_0

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->orbActorTable:I

    iget v5, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->actorTable:I

    if-ne v4, v5, :cond_0

    iget-wide v4, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->orbsAt:J

    sub-long v4, v2, v4

    const-wide/32 v6, 0x3b9aca00

    cmp-long v4, v4, v6

    if-gez v4, :cond_0

    .line 327
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->lastOrbs:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;

    return-object v1

    .line 328
    :cond_0
    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->actorTable:I

    .line 329
    add-int/lit8 v5, v4, -0x4

    const/16 v6, 0x10

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->pointer(II)Z

    move-result v7

    const/4 v8, 0x0

    if-eqz v7, :cond_a

    iget v7, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->totalOrbs:I

    if-ltz v7, :cond_a

    iget v7, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->totalOrbs:I

    const/16 v9, 0x7d0

    if-le v7, v9, :cond_1

    move-object v1, v8

    goto/16 :goto_5

    .line 330
    :cond_1
    iget-object v7, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->memory:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Memory;

    filled-new-array {v5}, [I

    move-result-object v5

    filled-new-array {v6}, [I

    move-result-object v9

    invoke-interface {v7, v5, v9}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Memory;->readMany([I[I)[[B

    move-result-object v5

    const/4 v7, 0x0

    aget-object v5, v5, v7

    .line 331
    invoke-static {v5, v7}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v9

    const v10, 0x678534

    if-eq v9, v10, :cond_2

    return-object v8

    .line 332
    :cond_2
    const/4 v9, 0x4

    invoke-static {v5, v9}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v9

    const/16 v10, 0x8

    invoke-static {v5, v10}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v5

    .line 333
    if-ltz v9, :cond_9

    if-lt v5, v9, :cond_9

    const/16 v10, 0x1000

    if-gt v5, v10, :cond_9

    add-int/lit8 v5, v4, 0xc

    mul-int/lit8 v10, v9, 0x40

    invoke-static {v5, v10}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->pointer(II)Z

    move-result v10

    if-nez v10, :cond_3

    goto/16 :goto_4

    .line 335
    :cond_3
    new-instance v10, Ljava/util/HashMap;

    invoke-direct {v10}, Ljava/util/HashMap;-><init>()V

    .line 336
    new-instance v11, Ljava/util/HashMap;

    invoke-direct {v11}, Ljava/util/HashMap;-><init>()V

    .line 337
    move v12, v7

    .line 338
    :goto_0
    if-ge v12, v9, :cond_8

    .line 339
    const/16 v13, 0x800

    sub-int v14, v9, v12

    invoke-static {v13, v14}, Ljava/lang/Math;->min(II)I

    move-result v13

    .line 340
    add-int/lit16 v14, v13, 0xff

    const/16 v15, 0x100

    div-int/2addr v14, v15

    new-array v7, v14, [I

    new-array v6, v14, [I

    .line 341
    const/4 v8, 0x0

    :goto_1
    if-ge v8, v14, :cond_4

    .line 342
    mul-int/lit16 v15, v8, 0x100

    add-int v18, v12, v15

    mul-int/lit8 v18, v18, 0x40

    add-int v18, v5, v18

    aput v18, v7, v8

    .line 343
    sub-int v15, v13, v15

    move/from16 v18, v5

    const/16 v5, 0x100

    invoke-static {v5, v15}, Ljava/lang/Math;->min(II)I

    move-result v15

    mul-int/lit8 v15, v15, 0x40

    aput v15, v6, v8

    .line 341
    add-int/lit8 v8, v8, 0x1

    move v15, v5

    move/from16 v5, v18

    goto :goto_1

    .line 345
    :cond_4
    move/from16 v18, v5

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->memory:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Memory;

    invoke-interface {v5, v7, v6}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Memory;->readMany([I[I)[[B

    move-result-object v5

    .line 346
    const/4 v6, 0x0

    :goto_2
    array-length v8, v5

    if-ge v6, v8, :cond_7

    .line 347
    aget-object v8, v5, v6

    .line 348
    const/4 v14, 0x0

    :goto_3
    array-length v15, v8

    if-ge v14, v15, :cond_6

    .line 349
    add-int/lit8 v15, v14, 0x10

    invoke-static {v8, v15}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v15

    move-object/from16 v17, v5

    iget v5, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->level:I

    if-eq v15, v5, :cond_5

    const/4 v1, 0x0

    return-object v1

    .line 350
    :cond_5
    add-int/lit8 v5, v14, 0x3c

    invoke-static {v8, v5}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v5

    .line 351
    add-int/lit8 v15, v14, 0x38

    invoke-static {v8, v15}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v15

    and-int/lit16 v15, v15, 0xff

    const/16 v16, 0x10

    shl-int/lit8 v15, v15, 0x10

    move/from16 v19, v9

    add-int/lit8 v9, v14, 0x30

    invoke-static {v8, v9}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v9

    const v20, 0xffff

    and-int v9, v9, v20

    or-int/2addr v9, v15

    .line 352
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v10, v15, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 353
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aget v9, v7, v6

    add-int/2addr v9, v14

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v11, v5, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 348
    add-int/lit8 v14, v14, 0x40

    move-object/from16 v5, v17

    move/from16 v9, v19

    goto :goto_3

    .line 346
    :cond_6
    move-object/from16 v17, v5

    move/from16 v19, v9

    const/16 v16, 0x10

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 356
    :cond_7
    move/from16 v19, v9

    const/16 v16, 0x10

    add-int/2addr v12, v13

    .line 357
    move/from16 v6, v16

    move/from16 v5, v18

    const/4 v7, 0x0

    const/4 v8, 0x0

    goto/16 :goto_0

    .line 358
    :cond_8
    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;

    invoke-direct {v5, v10, v11}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;-><init>(Ljava/util/Map;Ljava/util/Map;)V

    iput-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->lastOrbs:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;

    .line 359
    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->totalOrbs:I

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->orbTotal:I

    .line 360
    iput v4, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->orbActorTable:I

    .line 361
    iput-wide v2, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->orbsAt:J

    .line 362
    iget-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->lastOrbs:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;

    return-object v1

    .line 334
    :cond_9
    :goto_4
    const/4 v1, 0x0

    return-object v1

    .line 329
    :cond_a
    move-object v1, v8

    :goto_5
    return-object v1
.end method

.method readRewardPositions(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;[[I)Ljava/util/Map;
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;",
            "Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;",
            "[[I)",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 494
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    if-eqz p2, :cond_15

    array-length v3, v2

    if-nez v3, :cond_0

    goto/16 :goto_8

    .line 495
    :cond_0
    array-length v3, v2

    new-array v3, v3, [I

    array-length v4, v2

    new-array v4, v4, [I

    .line 496
    const/4 v5, 0x0

    move v6, v5

    :goto_0
    array-length v7, v2

    const/16 v8, 0x40

    const/4 v9, 0x1

    if-ge v6, v7, :cond_4

    .line 497
    invoke-static/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;->access$000(Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;)Ljava/util/Map;

    move-result-object v7

    aget-object v10, v2, v6

    aget v10, v10, v5

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-interface {v7, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    .line 498
    if-eqz v7, :cond_2

    aget-object v10, v2, v6

    aget v10, v10, v9

    invoke-virtual {v1, v10}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->cell(I)I

    move-result v10

    if-eqz v10, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    goto :goto_2

    :cond_2
    :goto_1
    move v7, v5

    :goto_2
    aput v7, v3, v6

    .line 499
    aget v7, v3, v6

    if-nez v7, :cond_3

    move v8, v9

    :cond_3
    aput v8, v4, v6

    .line 496
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 501
    :cond_4
    iget-object v6, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->memory:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Memory;

    invoke-interface {v6, v3, v4}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Memory;->readMany([I[I)[[B

    move-result-object v3

    .line 502
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 503
    move v6, v5

    :goto_3
    array-length v7, v3

    if-ge v6, v7, :cond_14

    .line 504
    aget-object v7, v3, v6

    .line 505
    aget-object v10, v2, v6

    aget v10, v10, v5

    aget-object v11, v2, v6

    aget v11, v11, v9

    .line 506
    array-length v12, v7

    if-ne v12, v8, :cond_12

    const/16 v12, 0x3c

    invoke-static {v7, v12}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v12

    if-ne v12, v10, :cond_12

    const/16 v10, 0x10

    invoke-static {v7, v10}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v12

    iget v13, v1, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Frame;->level:I

    if-ne v12, v13, :cond_12

    .line 507
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    invoke-interface {v4, v12}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_5

    move v14, v5

    move v5, v9

    goto/16 :goto_7

    .line 508
    :cond_5
    const/16 v12, 0xc

    invoke-static {v7, v12}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v13

    .line 509
    const/16 v14, 0x34

    invoke-static {v13, v14}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->processPointer(II)Z

    move-result v15

    if-nez v15, :cond_6

    move v14, v5

    move v5, v9

    goto/16 :goto_7

    .line 510
    :cond_6
    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->memory:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Memory;

    filled-new-array {v13}, [I

    move-result-object v8

    filled-new-array {v14}, [I

    move-result-object v14

    invoke-interface {v15, v8, v14}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Memory;->readMany([I[I)[[B

    move-result-object v8

    aget-object v8, v8, v5

    .line 511
    const/16 v14, 0x30

    invoke-static {v8, v14}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v14

    const/16 v15, 0x8

    invoke-static {v7, v15}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v7

    if-eq v14, v7, :cond_7

    move v14, v5

    move v5, v9

    goto/16 :goto_7

    .line 512
    :cond_7
    invoke-static {v8, v10}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v7

    .line 513
    move v8, v5

    :goto_4
    if-ge v8, v10, :cond_11

    const/4 v14, 0x4

    invoke-static {v7, v14}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->processPointer(II)Z

    move-result v16

    if-eqz v16, :cond_11

    .line 514
    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->memory:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Memory;

    filled-new-array {v7}, [I

    move-result-object v15

    filled-new-array {v14}, [I

    move-result-object v10

    invoke-interface {v9, v15, v10}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Memory;->readMany([I[I)[[B

    move-result-object v9

    aget-object v9, v9, v5

    invoke-static {v9, v5}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v9

    .line 515
    const/16 v10, 0x90

    invoke-static {v9, v10}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->processPointer(II)Z

    move-result v15

    if-nez v15, :cond_8

    move v14, v5

    const/4 v5, 0x1

    goto/16 :goto_7

    .line 516
    :cond_8
    iget-object v15, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->memory:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Memory;

    add-int/lit8 v18, v9, -0x4

    filled-new-array/range {v18 .. v18}, [I

    move-result-object v10

    const/16 v18, 0x94

    filled-new-array/range {v18 .. v18}, [I

    move-result-object v14

    invoke-interface {v15, v10, v14}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Memory;->readMany([I[I)[[B

    move-result-object v10

    aget-object v10, v10, v5

    .line 517
    invoke-static {v10, v12}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v14

    .line 518
    const/4 v15, 0x4

    invoke-static {v14, v15}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->processPointer(II)Z

    move-result v18

    if-nez v18, :cond_9

    move v14, v5

    const/4 v5, 0x1

    goto/16 :goto_7

    .line 519
    :cond_9
    invoke-static {v10, v5}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v15

    const v12, 0x782414

    if-ne v15, v12, :cond_f

    .line 520
    const/16 v12, 0x70

    invoke-static {v10, v12}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v12

    const/16 v15, 0x90

    invoke-static {v10, v15}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v15

    .line 521
    const/16 v5, 0x1c

    invoke-static {v12, v5}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->processPointer(II)Z

    move-result v5

    if-eqz v5, :cond_e

    const/4 v5, 0x4

    sub-int/2addr v15, v5

    const/16 v5, 0x10

    invoke-static {v15, v5}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->processPointer(II)Z

    move-result v17

    if-eqz v17, :cond_e

    .line 522
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->memory:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Memory;

    add-int/lit8 v12, v12, 0xc

    filled-new-array {v14, v12, v15}, [I

    move-result-object v12

    const/4 v14, 0x4

    const/16 v15, 0x10

    filled-new-array {v14, v15, v15}, [I

    move-result-object v0

    invoke-interface {v5, v12, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Memory;->readMany([I[I)[[B

    move-result-object v0

    .line 525
    const/4 v5, 0x2

    aget-object v5, v0, v5

    .line 526
    const/4 v12, 0x0

    aget-object v14, v0, v12

    invoke-static {v14, v12}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v14

    if-eq v14, v13, :cond_a

    move v14, v12

    const/4 v5, 0x1

    goto/16 :goto_7

    .line 527
    :cond_a
    invoke-static {v5, v12}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v14

    const v12, 0x64cc44

    if-ne v14, v12, :cond_d

    const/4 v12, 0x4

    invoke-static {v5, v12}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v12

    if-ne v12, v9, :cond_d

    .line 528
    const/16 v9, 0x8

    invoke-static {v5, v9}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v12

    const/4 v14, 0x6

    if-ne v12, v14, :cond_c

    const/16 v12, 0xc

    invoke-static {v5, v12}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->number([BI)F

    move-result v5

    int-to-float v14, v11

    cmpl-float v5, v5, v14

    if-nez v5, :cond_b

    .line 529
    const/4 v5, 0x1

    aget-object v0, v0, v5

    const/4 v14, 0x0

    invoke-static {v11, v0, v14}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->actor(I[BI)Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$Actor;

    move-result-object v0

    .line 530
    if-eqz v0, :cond_13

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v4, v7, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_7

    .line 528
    :cond_b
    const/4 v5, 0x1

    goto :goto_5

    :cond_c
    const/4 v5, 0x1

    const/16 v12, 0xc

    :goto_5
    const/4 v14, 0x0

    goto :goto_6

    .line 527
    :cond_d
    const/4 v5, 0x1

    const/16 v9, 0x8

    const/16 v12, 0xc

    const/4 v14, 0x0

    goto :goto_6

    .line 521
    :cond_e
    const/4 v5, 0x1

    const/16 v9, 0x8

    const/16 v12, 0xc

    const/4 v14, 0x0

    goto :goto_6

    .line 519
    :cond_f
    move v14, v5

    const/4 v5, 0x1

    const/16 v9, 0x8

    const/16 v12, 0xc

    .line 535
    :goto_6
    const/16 v0, 0x10

    invoke-static {v10, v0}, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->word([BI)I

    move-result v10

    .line 536
    if-ne v10, v7, :cond_10

    goto :goto_7

    .line 537
    :cond_10
    nop

    .line 513
    add-int/lit8 v8, v8, 0x1

    move v15, v9

    move v7, v10

    move v10, v0

    move v9, v5

    move v5, v14

    move-object/from16 v0, p0

    goto/16 :goto_4

    :cond_11
    move v14, v5

    move v5, v9

    goto :goto_7

    .line 506
    :cond_12
    move v14, v5

    move v5, v9

    .line 503
    :cond_13
    :goto_7
    add-int/lit8 v6, v6, 0x1

    move-object/from16 v0, p0

    move v9, v5

    move v5, v14

    const/16 v8, 0x40

    goto/16 :goto_3

    .line 540
    :cond_14
    return-object v4

    .line 494
    :cond_15
    :goto_8
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public reset()V
    .locals 3

    .line 675
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->nextMoodRead:J

    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->taskFlagsAt:J

    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->signatureAt:J

    .line 676
    const/4 v0, 0x0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->clockProcess:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->clockReference:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->animationGroup:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->moodContext:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->skeleton:I

    .line 677
    const/high16 v1, 0x7fc00000    # Float.NaN

    iput v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->clockHour:F

    .line 678
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->animationName:Ljava/lang/String;

    .line 679
    const v2, 0xffffff

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->light:I

    .line 680
    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->taskFlags:[B

    .line 681
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->stringPointer:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->symbol:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->perm:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->tasks:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->level:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->control:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->game:I

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->target:I

    .line 682
    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->scene:Ljava/lang/String;

    .line 683
    const/4 v2, -0x1

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->orbTotal:I

    .line 684
    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->orbActorTable:I

    .line 685
    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState;->lastOrbs:Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorState$OrbSnapshot;

    .line 686
    return-void
.end method
