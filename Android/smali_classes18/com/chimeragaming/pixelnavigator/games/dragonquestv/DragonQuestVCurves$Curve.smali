.class public final Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCurves$Curve;
.super Ljava/lang/Object;
.source "DragonQuestVCurves.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCurves;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Curve"
.end annotation


# instance fields
.field private final constant:Z

.field private final deltas:[I

.field private final finalValue:I

.field public final frames:J

.field public final kind:I

.field public final nativeBytes:I

.field private final starts:[J

.field private final values:[I


# direct methods
.method private constructor <init>(IIJZI[J[I[I)V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCurves$Curve;->kind:I

    .line 20
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCurves$Curve;->nativeBytes:I

    .line 21
    iput-wide p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCurves$Curve;->frames:J

    .line 22
    iput-boolean p5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCurves$Curve;->constant:Z

    .line 23
    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCurves$Curve;->finalValue:I

    .line 24
    iput-object p7, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCurves$Curve;->starts:[J

    .line 25
    iput-object p8, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCurves$Curve;->values:[I

    .line 26
    iput-object p9, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCurves$Curve;->deltas:[I

    .line 27
    return-void
.end method

.method synthetic constructor <init>(IIJZI[J[I[ILcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCurves$1;)V
    .locals 0

    .line 7
    invoke-direct/range {p0 .. p9}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCurves$Curve;-><init>(IIJZI[J[I[I)V

    return-void
.end method


# virtual methods
.method public fixedAt(J)F
    .locals 0

    .line 44
    invoke-virtual {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCurves$Curve;->valueAt(J)I

    move-result p1

    int-to-float p1, p1

    const/high16 p2, 0x45800000    # 4096.0f

    div-float/2addr p1, p2

    return p1
.end method

.method public isConstant()Z
    .locals 1

    .line 29
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCurves$Curve;->constant:Z

    return v0
.end method

.method public valueAt(J)I
    .locals 6

    .line 32
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-ltz v0, :cond_4

    .line 33
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCurves$Curve;->constant:Z

    if-nez v0, :cond_3

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCurves$Curve;->frames:J

    cmp-long v0, p1, v0

    if-ltz v0, :cond_0

    goto :goto_2

    .line 34
    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCurves$Curve;->starts:[J

    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    .line 35
    :goto_0
    if-ge v1, v0, :cond_2

    .line 36
    add-int v2, v1, v0

    add-int/lit8 v2, v2, 0x1

    ushr-int/lit8 v2, v2, 0x1

    .line 37
    iget-object v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCurves$Curve;->starts:[J

    aget-wide v4, v3, v2

    cmp-long v3, v4, p1

    if-gtz v3, :cond_1

    move v1, v2

    goto :goto_1

    .line 38
    :cond_1
    add-int/lit8 v2, v2, -0x1

    move v0, v2

    .line 39
    :goto_1
    goto :goto_0

    .line 40
    :cond_2
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCurves$Curve;->starts:[J

    aget-wide v2, v0, v1

    sub-long/2addr p1, v2

    const-wide/16 v2, 0x1

    add-long/2addr p1, v2

    .line 41
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCurves$Curve;->values:[I

    aget v0, v0, v1

    int-to-long v2, v0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCurves$Curve;->deltas:[I

    aget v0, v0, v1

    int-to-long v0, v0

    mul-long/2addr p1, v0

    add-long/2addr v2, p1

    long-to-int p1, v2

    return p1

    .line 33
    :cond_3
    :goto_2
    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVCurves$Curve;->finalValue:I

    return p1

    .line 32
    :cond_4
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Negative animation tick"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
