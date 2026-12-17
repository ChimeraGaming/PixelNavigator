.class final Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;
.super Ljava/lang/Object;
.source "GbaEncounterSurfaceReader.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Layout"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000(\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\t\n\u0002\u0008\u0015\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\u0008\u0082\u0008\u0018\u00002\u00020\u0001B7\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0003\u0012\u0006\u0010\u0005\u001a\u00020\u0006\u0012\u0006\u0010\u0007\u001a\u00020\u0006\u0012\u0006\u0010\u0008\u001a\u00020\u0006\u0012\u0006\u0010\t\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\n\u0010\u000bJ\t\u0010\u0014\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0015\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0016\u001a\u00020\u0006H\u00c6\u0003J\t\u0010\u0017\u001a\u00020\u0006H\u00c6\u0003J\t\u0010\u0018\u001a\u00020\u0006H\u00c6\u0003J\t\u0010\u0019\u001a\u00020\u0003H\u00c6\u0003JE\u0010\u001a\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00062\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00062\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u00062\u0008\u0008\u0002\u0010\t\u001a\u00020\u0003H\u00c6\u0001J\u0013\u0010\u001b\u001a\u00020\u001c2\u0008\u0010\u001d\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001e\u001a\u00020\u0003H\u00d6\u0001J\t\u0010\u001f\u001a\u00020 H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\rR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\rR\u0011\u0010\u0005\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u0011\u0010\u0007\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0010R\u0011\u0010\u0008\u001a\u00020\u0006\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0010R\u0011\u0010\t\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\r\u00a8\u0006!"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;",
        "",
        "width",
        "",
        "height",
        "map",
        "",
        "primaryAttributes",
        "secondaryAttributes",
        "mapType",
        "<init>",
        "(IIJJJI)V",
        "getWidth",
        "()I",
        "getHeight",
        "getMap",
        "()J",
        "getPrimaryAttributes",
        "getSecondaryAttributes",
        "getMapType",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "toString",
        "",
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


# instance fields
.field private final height:I

.field private final map:J

.field private final mapType:I

.field private final primaryAttributes:J

.field private final secondaryAttributes:J

.field private final width:I


# direct methods
.method public constructor <init>(IIJJJI)V
    .locals 0
    .param p1, "width"    # I
    .param p2, "height"    # I
    .param p3, "map"    # J
    .param p5, "primaryAttributes"    # J
    .param p7, "secondaryAttributes"    # J
    .param p9, "mapType"    # I

    .line 127
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 128
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->width:I

    .line 129
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->height:I

    .line 130
    iput-wide p3, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->map:J

    .line 131
    iput-wide p5, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->primaryAttributes:J

    .line 132
    iput-wide p7, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->secondaryAttributes:J

    .line 133
    iput p9, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->mapType:I

    .line 127
    return-void
.end method

.method public static synthetic copy$default(Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;IIJJJIILjava/lang/Object;)Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;
    .locals 10

    move-object v0, p0

    and-int/lit8 v1, p10, 0x1

    if-eqz v1, :cond_0

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->width:I

    goto :goto_0

    :cond_0
    move v1, p1

    :goto_0
    and-int/lit8 v2, p10, 0x2

    if-eqz v2, :cond_1

    iget v2, v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->height:I

    goto :goto_1

    :cond_1
    move v2, p2

    :goto_1
    and-int/lit8 v3, p10, 0x4

    if-eqz v3, :cond_2

    iget-wide v3, v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->map:J

    goto :goto_2

    :cond_2
    move-wide v3, p3

    :goto_2
    and-int/lit8 v5, p10, 0x8

    if-eqz v5, :cond_3

    iget-wide v5, v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->primaryAttributes:J

    goto :goto_3

    :cond_3
    move-wide v5, p5

    :goto_3
    and-int/lit8 v7, p10, 0x10

    if-eqz v7, :cond_4

    iget-wide v7, v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->secondaryAttributes:J

    goto :goto_4

    :cond_4
    move-wide/from16 v7, p7

    :goto_4
    and-int/lit8 v9, p10, 0x20

    if-eqz v9, :cond_5

    iget v9, v0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->mapType:I

    goto :goto_5

    :cond_5
    move/from16 v9, p9

    :goto_5
    move p1, v1

    move p2, v2

    move-wide p3, v3

    move-wide p5, v5

    move-wide/from16 p7, v7

    move/from16 p9, v9

    invoke-virtual/range {p0 .. p9}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->copy(IIJJJI)Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->width:I

    return v0
.end method

.method public final component2()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->height:I

    return v0
.end method

.method public final component3()J
    .locals 2

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->map:J

    return-wide v0
.end method

.method public final component4()J
    .locals 2

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->primaryAttributes:J

    return-wide v0
.end method

.method public final component5()J
    .locals 2

    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->secondaryAttributes:J

    return-wide v0
.end method

.method public final component6()I
    .locals 1

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->mapType:I

    return v0
.end method

.method public final copy(IIJJJI)Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;
    .locals 11

    new-instance v10, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;

    move-object v0, v10

    move v1, p1

    move v2, p2

    move-wide v3, p3

    move-wide/from16 v5, p5

    move-wide/from16 v7, p7

    move/from16 v9, p9

    invoke-direct/range {v0 .. v9}, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;-><init>(IIJJJI)V

    return-object v10
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    move-object v1, p1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;

    iget v3, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->width:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->width:I

    if-eq v3, v4, :cond_2

    return v2

    :cond_2
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->height:I

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->height:I

    if-eq v3, v4, :cond_3

    return v2

    :cond_3
    iget-wide v3, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->map:J

    iget-wide v5, v1, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->map:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_4

    return v2

    :cond_4
    iget-wide v3, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->primaryAttributes:J

    iget-wide v5, v1, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->primaryAttributes:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_5

    return v2

    :cond_5
    iget-wide v3, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->secondaryAttributes:J

    iget-wide v5, v1, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->secondaryAttributes:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_6

    return v2

    :cond_6
    iget v3, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->mapType:I

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->mapType:I

    if-eq v3, v1, :cond_7

    return v2

    :cond_7
    return v0
.end method

.method public final getHeight()I
    .locals 1

    .line 129
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->height:I

    return v0
.end method

.method public final getMap()J
    .locals 2

    .line 130
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->map:J

    return-wide v0
.end method

.method public final getMapType()I
    .locals 1

    .line 133
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->mapType:I

    return v0
.end method

.method public final getPrimaryAttributes()J
    .locals 2

    .line 131
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->primaryAttributes:J

    return-wide v0
.end method

.method public final getSecondaryAttributes()J
    .locals 2

    .line 132
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->secondaryAttributes:J

    return-wide v0
.end method

.method public final getWidth()I
    .locals 1

    .line 128
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->width:I

    return v0
.end method

.method public hashCode()I
    .locals 4

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->width:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->height:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-wide v2, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->map:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget-wide v2, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->primaryAttributes:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    add-int/2addr v1, v2

    mul-int/lit8 v0, v1, 0x1f

    iget-wide v2, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->secondaryAttributes:J

    invoke-static {v2, v3}, Ljava/lang/Long;->hashCode(J)I

    move-result v2

    add-int/2addr v0, v2

    mul-int/lit8 v1, v0, 0x1f

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->mapType:I

    invoke-static {v2}, Ljava/lang/Integer;->hashCode(I)I

    move-result v2

    add-int/2addr v1, v2

    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 11

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->width:I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->height:I

    iget-wide v2, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->map:J

    iget-wide v4, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->primaryAttributes:J

    iget-wide v6, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->secondaryAttributes:J

    iget v8, p0, Lcom/chimeragaming/pixelnavigator/emulation/GbaEncounterSurfaceReader$Layout;->mapType:I

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Layout(width="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v9, ", height="

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", map="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", primaryAttributes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", secondaryAttributes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mapType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
