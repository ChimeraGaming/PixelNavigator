.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;
.super Ljava/lang/Object;
.source "Bof4FieldActors.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$State;,
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Source;,
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Prop;,
        Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Sprite;
    }
.end annotation


# static fields
.field private static final PARTY_BASE:I = 0x83800

.field private static final atlases:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "[B>;"
        }
    .end annotation
.end field

.field private static final paint:Landroid/graphics/Paint;

.field private static partyArea:Ljava/lang/String;

.field private static partyBank:[B

.field private static partyDirectory:[B

.field private static final pickupPaint:Landroid/graphics/Paint;

.field private static final sources:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Source;",
            ">;"
        }
    .end annotation
.end field

.field private static final sprites:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Sprite;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile state:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$State;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 15
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$1;

    const/4 v1, 0x3

    const/high16 v2, 0x3f400000    # 0.75f

    const/4 v3, 0x1

    invoke-direct {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$1;-><init>(IFZ)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->sources:Ljava/util/Map;

    .line 18
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$2;

    const/16 v1, 0x60

    invoke-direct {v0, v1, v2, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$2;-><init>(IFZ)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->sprites:Ljava/util/Map;

    .line 21
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->paint:Landroid/graphics/Paint;

    .line 22
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v3}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->pickupPaint:Landroid/graphics/Paint;

    .line 23
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->atlases:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static address([BI)I
    .locals 0

    .line 36
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->word([BI)I

    move-result p0

    const p1, 0x1fffff

    and-int/2addr p0, p1

    return p0
.end method

.method private static area(I)Ljava/lang/String;
    .locals 3

    .line 37
    const v0, 0xfc00

    and-int/2addr v0, p0

    const/16 v1, 0x400

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    const-string v0, "D"

    goto :goto_0

    :cond_0
    const/16 v1, 0x800

    if-ne v0, v1, :cond_1

    const-string v0, "E"

    goto :goto_0

    :cond_1
    const/16 v1, 0x1000

    if-ne v0, v1, :cond_2

    const-string v0, "M"

    goto :goto_0

    :cond_2
    const/16 v1, 0x200

    if-ne v0, v1, :cond_3

    const-string v0, "S"

    goto :goto_0

    :cond_3
    move-object v0, v2

    :goto_0
    if-nez v0, :cond_4

    goto :goto_1

    :cond_4
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    and-int/lit16 p0, p0, 0x3ff

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v0, "%s%03d"

    invoke-static {v1, v0, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    :goto_1
    return-object v2
.end method

.method private static depth(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$State;[ILjava/lang/Object;)F
    .locals 3

    .line 210
    const/4 v0, 0x0

    aget v1, p1, v0

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$State;->party:[B

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$State;->npcs:[B

    :goto_0
    aget v1, p1, v2

    aget p1, p1, v0

    if-ne p1, v2, :cond_1

    const/16 p1, 0xfc

    goto :goto_1

    :cond_1
    const/16 p1, 0xc8

    :goto_1
    mul-int/2addr v1, p1

    add-int/lit8 p1, v1, 0xc

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->word([BI)I

    move-result p1

    int-to-float p1, p1

    add-int/lit8 v0, v1, 0x10

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->word([BI)I

    move-result v0

    int-to-float v0, v0

    add-int/lit8 v1, v1, 0x14

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->word([BI)I

    move-result p0

    int-to-float p0, p0

    invoke-static {p2, p1, v0, p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->depth(Ljava/lang/Object;FFF)F

    move-result p0

    return p0
.end method

.method private static draw(Landroid/content/Context;Landroid/graphics/Canvas;Ljava/lang/Object;Ljava/lang/Object;ZI)V
    .locals 27
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 154
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    sget-object v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$State;

    if-nez v6, :cond_0

    return-void

    :cond_0
    if-eqz v4, :cond_1

    iget-object v7, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$State;->party:[B

    goto :goto_0

    :cond_1
    iget-object v7, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$State;->npcs:[B

    :goto_0
    if-eqz v4, :cond_2

    const/16 v8, 0xfc

    goto :goto_1

    :cond_2
    const/16 v8, 0xc8

    :goto_1
    mul-int/2addr v8, v5

    add-int/lit8 v9, v8, 0xc

    invoke-static {v7, v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->word([BI)I

    move-result v10

    int-to-float v10, v10

    const/high16 v11, 0x46000000    # 8192.0f

    div-float/2addr v10, v11

    add-int/lit8 v12, v8, 0x10

    invoke-static {v7, v12}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->word([BI)I

    move-result v13

    int-to-float v13, v13

    div-float/2addr v13, v11

    add-int/lit8 v14, v8, 0x14

    invoke-static {v7, v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->word([BI)I

    move-result v15

    int-to-float v15, v15

    div-float/2addr v15, v11

    invoke-static {v2, v3, v10, v13, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->point(Ljava/lang/Object;Ljava/lang/Object;FFF)[F

    move-result-object v10

    .line 155
    const-string v15, "Scale"

    const-string v11, "RenderScale"

    const/16 v17, 0x1

    const/16 v18, 0x0

    if-nez v4, :cond_8

    aget-byte v19, v7, v8

    const/16 v20, 0x4

    and-int/lit8 v19, v19, 0x4

    if-eqz v19, :cond_8

    .line 156
    iget-object v4, v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$State;->area:Ljava/lang/String;

    invoke-static {v0, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->source(Landroid/content/Context;Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Source;

    move-result-object v4

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Source;->props:Ljava/util/Map;

    add-int/lit8 v6, v8, 0x54

    aget-byte v13, v7, v6

    const/16 v0, 0xff

    and-int/2addr v13, v0

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-interface {v4, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Prop;

    .line 157
    invoke-static/range {p2 .. p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->find(Ljava/lang/Object;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;

    move-result-object v13

    .line 158
    if-eqz v13, :cond_4

    invoke-static {v13, v7, v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->containerPicture(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Rendered;[BI)Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Picture;

    move-result-object v4

    if-nez v4, :cond_3

    return-void

    :cond_3
    new-instance v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Prop;

    const/4 v0, 0x0

    invoke-direct {v13, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Prop;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$1;)V

    iget-object v0, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Picture;->image:Landroid/graphics/Bitmap;

    iput-object v0, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Prop;->image:Landroid/graphics/Bitmap;

    iget v0, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Picture;->x:F

    iput v0, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Prop;->x:F

    iget v0, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Picture;->y:F

    iput v0, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Prop;->y:F

    iget v0, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap$Picture;->scale:F

    iput v0, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Prop;->scale:F

    const/high16 v0, 0x41c00000    # 24.0f

    iput v0, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Prop;->margin:F

    move-object v4, v13

    .line 159
    :cond_4
    if-nez v4, :cond_5

    return-void

    .line 160
    :cond_5
    invoke-static {v2, v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->number(Ljava/lang/Object;Ljava/lang/String;)F

    move-result v0

    const-string v11, "Margin"

    invoke-static {v2, v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->number(Ljava/lang/Object;Ljava/lang/String;)F

    move-result v11

    invoke-static {v7, v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->word([BI)I

    move-result v9

    int-to-float v9, v9

    const/high16 v13, 0x46000000    # 8192.0f

    div-float/2addr v9, v13

    invoke-static {v7, v12}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->word([BI)I

    move-result v12

    int-to-float v12, v12

    div-float/2addr v12, v13

    invoke-static {v7, v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->word([BI)I

    move-result v14

    int-to-float v14, v14

    div-float/2addr v14, v13

    .line 161
    aget-byte v6, v7, v6

    const/16 v13, 0xff

    and-int/2addr v6, v13

    invoke-static {v2, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->containerKind(Ljava/lang/Object;I)I

    move-result v6

    const/4 v13, 0x2

    if-ltz v6, :cond_6

    invoke-static {v7, v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->containerOrigin([BI)[F

    move-result-object v6

    aget v9, v6, v18

    aget v12, v6, v17

    aget v14, v6, v13

    .line 162
    :cond_6
    invoke-static {v2, v9, v12, v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->coordinates(Ljava/lang/Object;FFF)[F

    move-result-object v6

    .line 163
    aget v7, v6, v18

    const-string v8, "ProjectedMinX"

    invoke-static {v2, v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->number(Ljava/lang/Object;Ljava/lang/String;)F

    move-result v8

    sub-float/2addr v7, v8

    iget v8, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Prop;->x:F

    add-float/2addr v7, v8

    iget v8, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Prop;->margin:F

    iget v9, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Prop;->scale:F

    div-float/2addr v8, v9

    sub-float/2addr v7, v8

    mul-float/2addr v7, v0

    add-float/2addr v7, v11

    aget v6, v6, v17

    const-string v8, "ProjectedMinY"

    invoke-static {v2, v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->number(Ljava/lang/Object;Ljava/lang/String;)F

    move-result v8

    sub-float/2addr v6, v8

    iget v8, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Prop;->y:F

    add-float/2addr v6, v8

    iget v8, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Prop;->margin:F

    iget v9, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Prop;->scale:F

    div-float/2addr v8, v9

    sub-float/2addr v6, v8

    mul-float/2addr v6, v0

    add-float/2addr v11, v6

    .line 164
    invoke-static {v3, v7, v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->pixel(Ljava/lang/Object;FF)[F

    move-result-object v6

    iget-object v8, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Prop;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    int-to-float v8, v8

    mul-float/2addr v8, v0

    iget v9, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Prop;->scale:F

    div-float/2addr v8, v9

    add-float/2addr v8, v7

    invoke-static {v3, v8, v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->pixel(Ljava/lang/Object;FF)[F

    move-result-object v8

    iget-object v9, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Prop;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v9

    int-to-float v9, v9

    mul-float/2addr v9, v0

    iget v12, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Prop;->scale:F

    div-float/2addr v9, v12

    add-float/2addr v11, v9

    invoke-static {v3, v7, v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->pixel(Ljava/lang/Object;FF)[F

    move-result-object v7

    .line 165
    new-instance v9, Landroid/graphics/Matrix;

    invoke-direct {v9}, Landroid/graphics/Matrix;-><init>()V

    iget-object v11, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Prop;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v11

    int-to-float v11, v11

    iget-object v12, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Prop;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v12}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v12

    int-to-float v12, v12

    const/4 v14, 0x6

    new-array v13, v14, [F

    const/16 v19, 0x0

    aput v19, v13, v18

    aput v19, v13, v17

    const/16 v16, 0x2

    aput v11, v13, v16

    const/4 v11, 0x3

    aput v19, v13, v11

    aput v19, v13, v20

    const/16 v19, 0x5

    aput v12, v13, v19

    aget v12, v6, v18

    aget v6, v6, v17

    aget v21, v8, v18

    aget v8, v8, v17

    aget v22, v7, v18

    aget v7, v7, v17

    new-array v14, v14, [F

    aput v12, v14, v18

    aput v6, v14, v17

    const/4 v6, 0x2

    aput v21, v14, v6

    aput v8, v14, v11

    aput v22, v14, v20

    aput v7, v14, v19

    const/16 v25, 0x0

    const/16 v26, 0x3

    const/16 v23, 0x0

    move-object/from16 v21, v9

    move-object/from16 v22, v13

    move-object/from16 v24, v14

    invoke-virtual/range {v21 .. v26}, Landroid/graphics/Matrix;->setPolyToPoly([FI[FII)Z

    .line 166
    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Prop;->image:Landroid/graphics/Bitmap;

    sget-object v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v9, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    .line 167
    invoke-static {v2, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->pickupPending(Ljava/lang/Object;I)Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-static/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->pickupEnabled(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 168
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    const-wide/16 v6, 0x672

    rem-long/2addr v4, v6

    long-to-float v2, v4

    const v4, 0x44ce4000    # 1650.0f

    div-float/2addr v2, v4

    .line 169
    sget-object v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->pickupPaint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    sget-object v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->pickupPaint:Landroid/graphics/Paint;

    const/high16 v5, 0x40000000    # 2.0f

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 170
    sget-object v4, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->pickupPaint:Landroid/graphics/Paint;

    const/high16 v5, 0x43340000    # 180.0f

    const/high16 v6, 0x3f800000    # 1.0f

    sub-float v7, v6, v2

    mul-float/2addr v7, v5

    float-to-int v5, v7

    const/16 v7, 0xcc

    const/16 v8, 0x56

    const/16 v9, 0xff

    invoke-static {v5, v9, v7, v8}, Landroid/graphics/Color;->argb(IIII)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 171
    aget v4, v10, v18

    aget v5, v10, v17

    invoke-static {v3, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->number(Ljava/lang/Object;Ljava/lang/String;)F

    move-result v3

    mul-float/2addr v0, v3

    const/high16 v3, 0x40800000    # 4.0f

    mul-float/2addr v0, v3

    const/high16 v3, 0x41c00000    # 24.0f

    invoke-static {v3, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    add-float/2addr v2, v6

    mul-float/2addr v0, v2

    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->pickupPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v5, v0, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 173
    :cond_7
    return-void

    .line 175
    :cond_8
    move-object/from16 v0, p0

    invoke-static {v0, v4, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->sprite(Landroid/content/Context;ZI)Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Sprite;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 176
    :cond_9
    invoke-static {v2, v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->number(Ljava/lang/Object;Ljava/lang/String;)F

    move-result v2

    invoke-static {v3, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->number(Ljava/lang/Object;Ljava/lang/String;)F

    move-result v3

    mul-float/2addr v2, v3

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v2, v3

    .line 177
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Sprite;->image:Landroid/graphics/Bitmap;

    new-instance v4, Landroid/graphics/RectF;

    aget v5, v10, v18

    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Sprite;->left:I

    int-to-float v6, v6

    mul-float/2addr v6, v2

    add-float/2addr v5, v6

    aget v6, v10, v17

    iget v7, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Sprite;->top:I

    int-to-float v7, v7

    mul-float/2addr v7, v2

    add-float/2addr v6, v7

    aget v7, v10, v18

    iget v8, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Sprite;->left:I

    iget-object v9, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Sprite;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    add-int/2addr v8, v9

    int-to-float v8, v8

    mul-float/2addr v8, v2

    add-float/2addr v7, v8

    aget v8, v10, v17

    iget v9, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Sprite;->top:I

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Sprite;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    add-int/2addr v9, v0

    int-to-float v0, v9

    mul-float/2addr v0, v2

    add-float/2addr v8, v0

    invoke-direct {v4, v5, v6, v7, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->paint:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v3, v2, v4, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 178
    return-void
.end method

.method public static drawOthers(Landroid/content/Context;Landroid/graphics/Canvas;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 11

    .line 201
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$State;

    if-nez v1, :cond_0

    return-void

    .line 203
    :cond_0
    :try_start_0
    const-string v2, "BaseDescriptor"

    invoke-static {p4, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    const-string v3, "LayerOrder"

    invoke-static {p2, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 204
    const/4 v7, 0x0

    move v5, v7

    :goto_0
    const/4 v6, 0x3

    const/4 v8, 0x1

    if-ge v5, v6, :cond_2

    mul-int/lit16 v9, v5, 0xfc

    iget v10, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$State;->selected:I

    if-eq v5, v10, :cond_1

    iget-object v10, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$State;->party:[B

    aget-byte v10, v10, v9

    and-int/2addr v10, v6

    if-ne v10, v6, :cond_1

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$State;->party:[B

    add-int/lit8 v9, v9, 0x18

    aget-byte v6, v6, v9

    and-int/lit16 v6, v6, 0xff

    add-int/2addr v6, v2

    and-int/lit16 v6, v6, 0xff

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v3, v6}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    filled-new-array {v8, v5}, [I

    move-result-object v6

    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 205
    :cond_2
    move v5, v7

    :goto_1
    const/16 v9, 0x20

    if-ge v5, v9, :cond_4

    mul-int/lit16 v9, v5, 0xc8

    iget-object v10, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$State;->npcs:[B

    aget-byte v10, v10, v9

    and-int/2addr v10, v6

    if-ne v10, v6, :cond_3

    iget-object v10, v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$State;->npcs:[B

    add-int/lit8 v9, v9, 0x18

    aget-byte v9, v10, v9

    and-int/lit16 v9, v9, 0xff

    add-int/2addr v9, v2

    and-int/lit16 v9, v9, 0xff

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v3, v9}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_3

    filled-new-array {v7, v5}, [I

    move-result-object v9

    invoke-interface {v4, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 206
    :cond_4
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1, p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$$ExternalSyntheticLambda0;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$State;Ljava/lang/Object;)V

    invoke-static {v4, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 207
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_2
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    aget v2, v1, v7

    if-ne v2, v8, :cond_5

    move v5, v8

    goto :goto_3

    :cond_5
    move v5, v7

    :goto_3
    aget v6, v1, v8

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    invoke-static/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->draw(Landroid/content/Context;Landroid/graphics/Canvas;Ljava/lang/Object;Ljava/lang/Object;ZI)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    .line 208
    :catch_0
    move-exception v0

    :cond_6
    nop

    .line 209
    return-void
.end method

.method public static drawPlayer(Landroid/content/Context;Landroid/graphics/Canvas;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 7

    .line 212
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$State;

    if-nez v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    iget v6, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$State;->selected:I

    const/4 v5, 0x1

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    invoke-static/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->draw(Landroid/content/Context;Landroid/graphics/Canvas;Ljava/lang/Object;Ljava/lang/Object;ZI)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 213
    :goto_0
    return-void
.end method

.method private static get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 141
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "get"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, p1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    new-array v0, v1, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method private static half([BI)I
    .locals 1

    .line 34
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 p1, p1, 0x1

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x8

    or-int/2addr p0, v0

    return p0
.end method

.method static synthetic lambda$drawOthers$0(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$State;Ljava/lang/Object;[I[I)I
    .locals 0

    .line 206
    invoke-static {p0, p2, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->depth(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$State;[ILjava/lang/Object;)F

    move-result p2

    invoke-static {p0, p3, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->depth(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$State;[ILjava/lang/Object;)F

    move-result p0

    invoke-static {p2, p0}, Ljava/lang/Float;->compare(FF)I

    move-result p0

    return p0
.end method

.method private static number(Ljava/lang/Object;Ljava/lang/String;)F
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 142
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->get(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    return p0
.end method

.method private static pickupEnabled(Landroid/content/Context;)Z
    .locals 6

    .line 186
    const/4 v0, 0x1

    :try_start_0
    const-string v1, "com.chimeragaming.pixelnavigator.PixelNavigatorSettings"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 187
    const-string v2, "boolean"

    const-class v3, Landroid/content/Context;

    const-class v4, Ljava/lang/String;

    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    filled-new-array {v3, v4, v5}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const-string v3, "INSTANCE"

    invoke-virtual {v1, v3}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    const-string v3, "show_pickup_items"

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    filled-new-array {p0, v3, v4}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v2, v1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 188
    :catch_0
    move-exception p0

    return v0
.end method

.method public static pickupPending(Ljava/lang/Object;I)Z
    .locals 4

    .line 180
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$State;

    const/4 v1, 0x0

    if-eqz v0, :cond_4

    if-ltz p1, :cond_4

    const/16 v2, 0x20

    if-lt p1, v2, :cond_0

    goto :goto_0

    :cond_0
    mul-int/lit16 p1, p1, 0xc8

    .line 181
    iget-object v2, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$State;->npcs:[B

    aget-byte v2, v2, p1

    const/4 v3, 0x7

    and-int/2addr v2, v3

    if-eq v2, v3, :cond_1

    return v1

    .line 182
    :cond_1
    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$State;->npcs:[B

    add-int/lit8 p1, p1, 0x54

    aget-byte p1, v0, p1

    and-int/lit16 p1, p1, 0xff

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->containerKind(Ljava/lang/Object;I)I

    move-result p0

    if-eqz p0, :cond_2

    const/4 p1, 0x2

    if-ne p0, p1, :cond_3

    :cond_2
    const/4 v1, 0x1

    :cond_3
    return v1

    .line 180
    :cond_4
    :goto_0
    return v1
.end method

.method private static pixel(Ljava/lang/Object;FF)[F
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 150
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    sget-object v1, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    sget-object v2, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    filled-new-array {v1, v2}, [Ljava/lang/Class;

    move-result-object v1

    const-string v2, "point"

    invoke-virtual {v0, v2, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 151
    const-string p1, "First"

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->number(Ljava/lang/Object;Ljava/lang/String;)F

    move-result p1

    const-string p2, "Second"

    invoke-static {p0, p2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->number(Ljava/lang/Object;Ljava/lang/String;)F

    move-result p0

    const/4 p2, 0x2

    new-array p2, p2, [F

    const/4 v0, 0x0

    aput p1, p2, v0

    aput p0, p2, v1

    return-object p2
.end method

.method private static point(Ljava/lang/Object;Ljava/lang/Object;FFF)[F
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 144
    const-string v0, "RenderScale"

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->number(Ljava/lang/Object;Ljava/lang/String;)F

    move-result v0

    const-string v1, "Margin"

    invoke-static {p0, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->number(Ljava/lang/Object;Ljava/lang/String;)F

    move-result v1

    .line 145
    invoke-static {p0, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->coordinates(Ljava/lang/Object;FFF)[F

    move-result-object p2

    .line 146
    const/4 p3, 0x0

    aget p3, p2, p3

    const-string p4, "ProjectedMinX"

    invoke-static {p0, p4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->number(Ljava/lang/Object;Ljava/lang/String;)F

    move-result p4

    sub-float/2addr p3, p4

    mul-float/2addr p3, v0

    add-float/2addr p3, v1

    const/4 p4, 0x1

    aget p2, p2, p4

    const-string p4, "ProjectedMinY"

    invoke-static {p0, p4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->number(Ljava/lang/Object;Ljava/lang/String;)F

    move-result p0

    sub-float/2addr p2, p0

    mul-float/2addr p2, v0

    add-float/2addr v1, p2

    .line 147
    invoke-static {p1, p3, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->pixel(Ljava/lang/Object;FF)[F

    move-result-object p0

    return-object p0
.end method

.method private static read(Ljava/io/InputStream;I)[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 59
    if-ltz p1, :cond_2

    const/high16 v0, 0x100000

    if-gt p1, v0, :cond_2

    new-array v0, p1, [B

    const/4 v1, 0x0

    .line 60
    :goto_0
    if-ge v1, p1, :cond_1

    sub-int v2, p1, v1

    invoke-virtual {p0, v0, v1, v2}, Ljava/io/InputStream;->read([BII)I

    move-result v2

    if-ltz v2, :cond_0

    add-int/2addr v1, v2

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/io/EOFException;

    invoke-direct {p0}, Ljava/io/EOFException;-><init>()V

    throw p0

    :cond_1
    return-object v0

    .line 59
    :cond_2
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Invalid actor bank length"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static readInt(Ljava/io/InputStream;)I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 57
    const/4 v0, 0x4

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->read(Ljava/io/InputStream;I)[B

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->word([BI)I

    move-result p0

    return p0
.end method

.method private static source(Landroid/content/Context;Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Source;
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 73
    move-object/from16 v0, p1

    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->sources:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Source;

    if-eqz v1, :cond_0

    return-object v1

    .line 74
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "actors/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".bin"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object/from16 v2, p0

    invoke-static {v2, v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4MapAssets;->open(Landroid/content/Context;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    .line 75
    const/4 v2, 0x4

    :try_start_0
    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->read(Ljava/io/InputStream;I)[B

    move-result-object v3

    new-array v2, v2, [B

    fill-array-data v2, :array_0

    invoke-static {v3, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v2

    if-eqz v2, :cond_e

    .line 76
    new-instance v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Source;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Source;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$1;)V

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->readInt(Ljava/io/InputStream;)I

    move-result v4

    invoke-static {v1, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->read(Ljava/io/InputStream;I)[B

    move-result-object v4

    iput-object v4, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Source;->animations:[B

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->readInt(Ljava/io/InputStream;)I

    move-result v4

    invoke-static {v1, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->read(Ljava/io/InputStream;I)[B

    move-result-object v4

    iput-object v4, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Source;->palette:[B

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->readInt(Ljava/io/InputStream;)I

    move-result v4

    invoke-static {v1, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->read(Ljava/io/InputStream;I)[B

    move-result-object v4

    iput-object v4, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Source;->metadata:[B

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->readInt(Ljava/io/InputStream;)I

    move-result v4

    .line 77
    if-ltz v4, :cond_d

    const/16 v5, 0x40

    if-gt v4, v5, :cond_d

    .line 78
    const/4 v6, 0x0

    :goto_0
    if-ge v6, v4, :cond_7

    .line 79
    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->readInt(Ljava/io/InputStream;)I

    move-result v7

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->readInt(Ljava/io/InputStream;)I

    move-result v8

    invoke-static {v1, v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->read(Ljava/io/InputStream;I)[B

    move-result-object v8

    shr-int/lit8 v9, v7, 0x8

    and-int/lit16 v9, v9, 0xff

    ushr-int/lit8 v10, v7, 0x18

    and-int/lit16 v10, v10, 0xff

    const/16 v11, 0x20

    mul-int/2addr v10, v11

    ushr-int/lit8 v7, v7, 0x10

    and-int/lit16 v7, v7, 0xff

    mul-int/2addr v7, v11

    .line 80
    array-length v12, v8

    const/4 v13, 0x1

    if-ne v12, v13, :cond_1

    goto :goto_4

    .line 81
    :cond_1
    if-eqz v9, :cond_6

    array-length v12, v8

    rem-int/lit16 v12, v12, 0x800

    if-nez v12, :cond_6

    .line 82
    const/4 v12, 0x0

    :goto_1
    array-length v13, v8

    div-int/lit16 v13, v13, 0x800

    if-ge v12, v13, :cond_5

    const/4 v13, 0x0

    :goto_2
    if-ge v13, v11, :cond_4

    const/4 v14, 0x0

    :goto_3
    if-ge v14, v11, :cond_3

    .line 83
    rem-int v15, v12, v9

    mul-int/2addr v15, v11

    add-int/2addr v15, v10

    add-int/2addr v15, v14

    div-int v16, v12, v9

    mul-int/lit8 v16, v16, 0x20

    add-int v16, v7, v16

    add-int v11, v16, v13

    .line 84
    const/16 v5, 0x400

    if-ge v15, v5, :cond_2

    const/16 v5, 0x200

    if-ge v11, v5, :cond_2

    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Source;->vram:[S

    mul-int/lit16 v11, v11, 0x400

    add-int/2addr v11, v15

    mul-int/lit16 v15, v12, 0x800

    mul-int/lit8 v17, v13, 0x40

    add-int v15, v15, v17

    mul-int/lit8 v17, v14, 0x2

    add-int v15, v15, v17

    invoke-static {v8, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->half([BI)I

    move-result v15

    int-to-short v15, v15

    aput-short v15, v5, v11

    .line 82
    :cond_2
    add-int/lit8 v14, v14, 0x1

    const/16 v11, 0x20

    goto :goto_3

    :cond_3
    add-int/lit8 v13, v13, 0x1

    const/16 v11, 0x20

    goto :goto_2

    :cond_4
    add-int/lit8 v12, v12, 0x1

    const/16 v11, 0x20

    goto :goto_1

    .line 78
    :cond_5
    :goto_4
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 81
    :cond_6
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Invalid texture upload"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 87
    :cond_7
    invoke-virtual {v1}, Ljava/io/InputStream;->read()I

    move-result v4

    const/16 v5, 0x50

    if-ne v4, v5, :cond_b

    .line 88
    invoke-virtual {v1}, Ljava/io/InputStream;->read()I

    move-result v4

    const/16 v6, 0x52

    if-ne v4, v6, :cond_a

    invoke-virtual {v1}, Ljava/io/InputStream;->read()I

    move-result v4

    if-ne v4, v5, :cond_a

    invoke-virtual {v1}, Ljava/io/InputStream;->read()I

    move-result v4

    const/16 v5, 0x31

    if-ne v4, v5, :cond_a

    .line 89
    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->readInt(Ljava/io/InputStream;)I

    move-result v4

    if-ltz v4, :cond_9

    const/16 v5, 0x100

    if-gt v4, v5, :cond_9

    .line 90
    const/4 v5, 0x0

    :goto_5
    if-ge v5, v4, :cond_b

    .line 91
    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->readInt(Ljava/io/InputStream;)I

    move-result v6

    new-instance v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Prop;

    invoke-direct {v7, v3}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Prop;-><init>(Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$1;)V

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->readInt(Ljava/io/InputStream;)I

    move-result v8

    invoke-static {v8}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v8

    iput v8, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Prop;->x:F

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->readInt(Ljava/io/InputStream;)I

    move-result v8

    invoke-static {v8}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v8

    iput v8, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Prop;->y:F

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->readInt(Ljava/io/InputStream;)I

    move-result v8

    invoke-static {v8}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v8

    iput v8, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Prop;->scale:F

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->readInt(Ljava/io/InputStream;)I

    move-result v8

    invoke-static {v8}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result v8

    iput v8, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Prop;->margin:F

    .line 92
    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->readInt(Ljava/io/InputStream;)I

    move-result v8

    invoke-static {v1, v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->read(Ljava/io/InputStream;I)[B

    move-result-object v8

    array-length v9, v8

    const/4 v10, 0x0

    invoke-static {v8, v10, v9}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v8

    iput-object v8, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Prop;->image:Landroid/graphics/Bitmap;

    .line 93
    iget-object v8, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Prop;->image:Landroid/graphics/Bitmap;

    if-eqz v8, :cond_8

    iget v8, v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Prop;->scale:F

    const/4 v9, 0x0

    cmpg-float v8, v8, v9

    if-lez v8, :cond_8

    iget-object v8, v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Source;->props:Ljava/util/Map;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v8, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 90
    add-int/lit8 v5, v5, 0x1

    goto :goto_5

    .line 93
    :cond_8
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Invalid object texture"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 89
    :cond_9
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Invalid object count"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 88
    :cond_a
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Invalid object bank"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 96
    :cond_b
    if-eqz v1, :cond_c

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 97
    :cond_c
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->sources:Ljava/util/Map;

    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v2

    .line 77
    :cond_d
    :try_start_1
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Invalid texture count"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 75
    :cond_e
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Invalid actor bank"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 74
    :catchall_0
    move-exception v0

    move-object v2, v0

    if-eqz v1, :cond_f

    :try_start_2
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_6

    :catchall_1
    move-exception v0

    move-object v1, v0

    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_f
    :goto_6
    throw v2

    :array_0
    .array-data 1
        0x42t
        0x4ft
        0x46t
        0x32t
    .end array-data
.end method

.method public static declared-synchronized sprite(Landroid/content/Context;ZI)Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Sprite;
    .locals 41

    move/from16 v0, p1

    move/from16 v1, p2

    const-class v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;

    monitor-enter v2

    .line 100
    :try_start_0
    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$State;

    const/4 v4, 0x0

    if-eqz v3, :cond_2e

    if-ltz v1, :cond_2e

    const/4 v6, 0x3

    if-eqz v0, :cond_0

    move v7, v6

    goto :goto_0

    :cond_0
    const/16 v7, 0x20

    :goto_0
    if-lt v1, v7, :cond_1

    move-object v1, v4

    goto/16 :goto_1f

    .line 101
    :cond_1
    if-eqz v0, :cond_2

    iget-object v7, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$State;->party:[B

    goto :goto_1

    :cond_2
    iget-object v7, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$State;->npcs:[B

    :goto_1
    if-eqz v0, :cond_3

    const/16 v8, 0xfc

    goto :goto_2

    :cond_3
    const/16 v8, 0xc8

    :goto_2
    mul-int/2addr v8, v1

    .line 102
    aget-byte v9, v7, v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    and-int/2addr v9, v6

    if-eq v9, v6, :cond_4

    monitor-exit v2

    return-object v4

    .line 103
    :cond_4
    if-nez v0, :cond_5

    :try_start_1
    aget-byte v6, v7, v8
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    and-int/lit8 v6, v6, 0x4

    if-eqz v6, :cond_5

    monitor-exit v2

    return-object v4

    .line 105
    :cond_5
    const v6, 0x83800

    const/4 v10, 0x1

    if-nez v0, :cond_7

    add-int/lit8 v11, v8, 0x70

    :try_start_2
    invoke-static {v7, v11}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->address([BI)I

    move-result v11

    if-lt v11, v6, :cond_6

    goto :goto_3

    :cond_6
    const/4 v11, 0x0

    goto :goto_4

    .line 139
    :catch_0
    move-exception v0

    goto/16 :goto_1e

    .line 105
    :cond_7
    :goto_3
    move v11, v10

    .line 106
    :goto_4
    if-eqz v11, :cond_8

    move-object v12, v4

    goto :goto_5

    :cond_8
    iget-object v12, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$State;->area:Ljava/lang/String;

    move-object/from16 v13, p0

    invoke-static {v13, v12}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->source(Landroid/content/Context;Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Source;

    move-result-object v12

    :goto_5
    if-eqz v11, :cond_9

    iget-object v13, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$State;->bank:[B

    goto :goto_6

    :cond_9
    iget-object v13, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Source;->animations:[B

    :goto_6
    if-eqz v11, :cond_a

    goto :goto_7

    :cond_a
    const v6, 0x3e000

    .line 107
    :goto_7
    add-int/lit8 v14, v8, 0x70

    invoke-static {v7, v14}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->address([BI)I

    move-result v14

    sub-int/2addr v14, v6

    add-int/lit8 v15, v8, 0x74

    invoke-static {v7, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->address([BI)I

    move-result v15

    sub-int/2addr v15, v6

    .line 108
    if-ltz v14, :cond_2d

    if-ltz v15, :cond_2d

    const/4 v5, 0x2

    add-int/2addr v14, v5

    array-length v5, v13

    if-ge v14, v5, :cond_2d

    add-int/lit8 v5, v15, 0x2

    array-length v14, v13

    if-lt v5, v14, :cond_b

    goto/16 :goto_1d

    .line 109
    :cond_b
    add-int/lit16 v5, v8, 0x82

    invoke-static {v7, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->half([BI)I

    move-result v5

    add-int/2addr v15, v5

    aget-byte v5, v13, v15

    and-int/lit16 v5, v5, 0xff

    add-int/lit8 v14, v8, 0x61

    aget-byte v14, v7, v14

    and-int/2addr v14, v10

    add-int/lit8 v17, v8, 0x54

    aget-byte v10, v7, v17

    and-int/lit16 v10, v10, 0xff

    .line 110
    if-eqz v5, :cond_2c

    const/16 v4, 0x40

    if-gt v5, v4, :cond_2c

    add-int/lit8 v19, v15, 0x1

    mul-int/lit8 v20, v5, 0x7

    add-int v4, v19, v20

    array-length v9, v13

    if-le v4, v9, :cond_c

    goto/16 :goto_1c

    .line 111
    :cond_c
    if-eqz v11, :cond_d

    move-object v4, v13

    goto :goto_8

    :cond_d
    iget-object v4, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$State;->palette:[B

    :goto_8
    if-eqz v11, :cond_e

    add-int/lit8 v9, v8, 0x78

    invoke-static {v7, v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->address([BI)I

    move-result v9

    sub-int/2addr v9, v6

    goto :goto_9

    :cond_e
    const/4 v9, 0x0

    .line 112
    :goto_9
    if-eqz v11, :cond_f

    add-int/lit8 v10, v9, 0x4

    invoke-static {v13, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->word([BI)I

    move-result v10

    add-int/lit8 v10, v10, 0x4

    add-int/2addr v9, v10

    move/from16 v22, v5

    const/4 v5, 0x0

    goto :goto_a

    :cond_f
    iget-object v9, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Source;->metadata:[B

    move/from16 v22, v5

    const/4 v5, 0x0

    invoke-static {v9, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->word([BI)I

    move-result v9
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-lt v10, v9, :cond_10

    monitor-exit v2

    const/4 v1, 0x0

    return-object v1

    :cond_10
    :try_start_3
    iget-object v9, v12, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Source;->metadata:[B

    mul-int/lit8 v10, v10, 0x8

    add-int/lit8 v10, v10, 0x6

    aget-byte v9, v9, v10

    and-int/lit16 v9, v9, 0xff

    const/16 v10, 0x20

    mul-int/2addr v9, v10

    .line 113
    :goto_a
    if-ltz v9, :cond_2b

    add-int/lit8 v10, v9, 0x20

    array-length v5, v4

    if-le v10, v5, :cond_11

    goto/16 :goto_1b

    .line 114
    :cond_11
    invoke-static {v4, v9, v10}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v5

    invoke-static {v5}, Ljava/util/Arrays;->hashCode([B)I

    move-result v5

    .line 115
    if-eqz v11, :cond_12

    add-int/lit8 v10, v8, 0x78

    invoke-static {v7, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->address([BI)I

    move-result v10

    sub-int/2addr v10, v6

    goto :goto_b

    :cond_12
    const/4 v10, 0x0

    .line 116
    :goto_b
    if-eqz v11, :cond_13

    add-int/lit8 v6, v10, 0xc

    invoke-static {v13, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->word([BI)I

    move-result v6

    add-int/2addr v6, v10

    add-int/lit8 v16, v8, 0x62

    aget-byte v16, v7, v16

    and-int/lit8 v16, v16, 0x7f

    add-int v6, v6, v16

    aget-byte v6, v13, v6

    and-int/lit16 v6, v6, 0xff

    goto :goto_c

    :cond_13
    const/4 v6, 0x0

    .line 117
    :goto_c
    move-object/from16 v16, v12

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$State;->area:Ljava/lang/String;

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v12, ":"

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ":"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 118
    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->sprites:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Sprite;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v1, :cond_14

    monitor-exit v2

    return-object v1

    .line 119
    :cond_14
    const/16 v1, 0x10

    :try_start_4
    new-array v3, v1, [I

    const/4 v5, 0x0

    :goto_d
    if-ge v5, v1, :cond_16

    mul-int/lit8 v12, v5, 0x2

    add-int/2addr v12, v9

    invoke-static {v4, v12}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->half([BI)I

    move-result v12

    if-nez v12, :cond_15

    const/4 v1, 0x0

    goto :goto_e

    :cond_15
    and-int/lit8 v15, v12, 0x1f

    mul-int/lit16 v15, v15, 0xff

    div-int/lit8 v15, v15, 0x1f

    shr-int/lit8 v23, v12, 0x5

    and-int/lit8 v1, v23, 0x1f

    mul-int/lit16 v1, v1, 0xff

    div-int/lit8 v1, v1, 0x1f

    shr-int/lit8 v12, v12, 0xa

    and-int/lit8 v12, v12, 0x1f

    mul-int/lit16 v12, v12, 0xff

    div-int/lit8 v12, v12, 0x1f

    invoke-static {v15, v1, v12}, Landroid/graphics/Color;->rgb(III)I

    move-result v1

    :goto_e
    aput v1, v3, v5

    add-int/lit8 v5, v5, 0x1

    const/16 v1, 0x10

    goto :goto_d

    .line 120
    :cond_16
    nop

    .line 121
    const/16 v1, -0x100

    move v5, v1

    const/4 v9, 0x0

    const/16 v12, 0x100

    const/16 v15, 0x100

    :goto_f
    move/from16 v4, v22

    if-ge v9, v4, :cond_17

    mul-int/lit8 v22, v9, 0x7

    add-int v22, v19, v22

    move-object/from16 v23, v0

    aget-byte v0, v13, v22

    add-int/lit8 v24, v22, 0x1

    move/from16 v25, v14

    aget-byte v14, v13, v24

    add-int/lit8 v24, v22, 0x4

    move-object/from16 v26, v3

    aget-byte v3, v13, v24

    and-int/lit16 v3, v3, 0xff

    add-int/lit8 v22, v22, 0x5

    move-object/from16 v24, v7

    aget-byte v7, v13, v22

    and-int/lit16 v7, v7, 0xff

    invoke-static {v12, v0}, Ljava/lang/Math;->min(II)I

    move-result v12

    invoke-static {v15, v14}, Ljava/lang/Math;->min(II)I

    move-result v15

    add-int/2addr v0, v3

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v1

    add-int/2addr v14, v7

    invoke-static {v5, v14}, Ljava/lang/Math;->max(II)I

    move-result v5

    add-int/lit8 v9, v9, 0x1

    move/from16 v22, v4

    move-object/from16 v0, v23

    move-object/from16 v7, v24

    move/from16 v14, v25

    move-object/from16 v3, v26

    goto :goto_f

    .line 122
    :cond_17
    move-object/from16 v23, v0

    move-object/from16 v26, v3

    move-object/from16 v24, v7

    move/from16 v25, v14

    if-le v1, v12, :cond_2a

    if-le v5, v15, :cond_2a

    sub-int v0, v1, v12

    const/16 v3, 0x100

    if-gt v0, v3, :cond_2a

    sub-int/2addr v5, v15

    if-le v5, v3, :cond_18

    goto/16 :goto_1a

    .line 123
    :cond_18
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v5, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    mul-int/2addr v3, v5

    new-array v3, v3, [I

    .line 124
    const/4 v5, 0x0

    :goto_10
    if-ge v5, v4, :cond_28

    .line 125
    mul-int/lit8 v7, v5, 0x7

    add-int v7, v19, v7

    aget-byte v9, v13, v7

    add-int/lit8 v14, v7, 0x1

    aget-byte v14, v13, v14

    add-int/lit8 v22, v7, 0x2

    move/from16 v27, v4

    aget-byte v4, v13, v22

    and-int/lit16 v4, v4, 0xff

    add-int/lit8 v22, v7, 0x3

    move/from16 p2, v1

    aget-byte v1, v13, v22

    and-int/lit16 v1, v1, 0xff

    add-int/lit8 v22, v7, 0x4

    move/from16 v28, v5

    aget-byte v5, v13, v22

    and-int/lit16 v5, v5, 0xff

    add-int/lit8 v22, v7, 0x5

    move-object/from16 v29, v3

    aget-byte v3, v13, v22

    and-int/lit16 v3, v3, 0xff

    add-int/lit8 v7, v7, 0x6

    aget-byte v7, v13, v7

    and-int/lit16 v7, v7, 0xff

    .line 126
    nop

    .line 127
    if-eqz v11, :cond_1e

    invoke-static {v13, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->word([BI)I

    move-result v22

    move-object/from16 v35, v0

    add-int v0, v10, v22

    invoke-static {v13, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->word([BI)I

    move-result v22

    move/from16 v30, v10

    div-int/lit8 v10, v22, 0x4
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-lt v6, v10, :cond_1a

    :cond_19
    :goto_11
    monitor-exit v2

    const/4 v1, 0x0

    return-object v1

    :cond_1a
    mul-int/lit8 v10, v6, 0x4

    add-int/2addr v10, v0

    :try_start_5
    invoke-static {v13, v10}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->word([BI)I

    move-result v10

    add-int/2addr v0, v10

    invoke-static {v13, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->half([BI)I

    move-result v10

    mul-int/lit8 v10, v10, 0x4

    move/from16 v22, v6

    add-int/lit8 v6, v0, 0x2

    invoke-static {v13, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->half([BI)I

    move-result v6

    move/from16 v31, v7

    sget-object v7, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->atlases:Ljava/util/Map;

    move/from16 v32, v14

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-interface {v7, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [B

    if-nez v7, :cond_1d

    add-int/lit8 v7, v0, 0x4

    invoke-static {v13, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->word([BI)I

    move-result v7

    if-nez v7, :cond_1b

    add-int/lit8 v7, v0, 0x8

    mul-int v14, v10, v6

    const/16 v33, 0x2

    div-int/lit8 v14, v14, 0x2

    add-int/2addr v14, v7

    invoke-static {v13, v7, v14}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v7

    goto :goto_12

    :cond_1b
    const/4 v14, 0x2

    if-ne v7, v14, :cond_19

    add-int/lit8 v7, v0, 0x8

    invoke-static {v13, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->unpack([BI)[B

    move-result-object v7

    :goto_12
    array-length v14, v7

    mul-int v33, v10, v6

    move/from16 p0, v6

    const/16 v34, 0x2

    div-int/lit8 v6, v33, 0x2

    if-eq v14, v6, :cond_1c

    goto :goto_11

    :cond_1c
    sget-object v6, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->atlases:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v6, v0, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move/from16 v6, p0

    goto :goto_13

    :cond_1d
    move/from16 p0, v6

    const/16 v34, 0x2

    goto :goto_13

    :cond_1e
    move-object/from16 v35, v0

    move/from16 v22, v6

    move/from16 v31, v7

    move/from16 v30, v10

    move/from16 v32, v14

    const/16 v34, 0x2

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v10, 0x0

    .line 128
    :goto_13
    const/4 v0, 0x0

    :goto_14
    if-ge v0, v3, :cond_27

    const/4 v14, 0x0

    :goto_15
    if-ge v14, v5, :cond_26

    .line 129
    move-object/from16 v33, v13

    add-int v13, v4, v14

    move/from16 p0, v4

    add-int v4, v1, v0

    .line 130
    if-eqz v11, :cond_21

    if-ge v13, v10, :cond_20

    if-lt v4, v6, :cond_1f

    goto :goto_16

    :cond_1f
    mul-int/2addr v4, v10

    add-int/2addr v4, v13

    div-int/lit8 v13, v4, 0x2

    aget-byte v13, v7, v13
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    and-int/lit8 v4, v4, 0x1

    mul-int/lit8 v4, v4, 0x4

    shr-int v4, v13, v4

    and-int/lit8 v4, v4, 0xf

    move/from16 v38, v1

    move-object/from16 v13, v16

    const/16 v21, 0x40

    const/16 v39, 0x10

    move/from16 v16, v6

    goto :goto_17

    :cond_20
    :goto_16
    monitor-exit v2

    const/4 v1, 0x0

    return-object v1

    .line 131
    :cond_21
    add-int/lit8 v36, v8, 0x56

    :try_start_6
    aget-byte v36, v24, v36

    and-int/lit8 v36, v36, 0x1f

    add-int/lit8 v37, v8, 0x57

    move/from16 v38, v1

    aget-byte v1, v24, v37

    and-int/lit16 v1, v1, 0xff

    add-int/2addr v4, v1

    and-int/lit16 v1, v4, 0xff

    and-int/lit16 v4, v13, 0xff

    move-object/from16 v13, v16

    move/from16 v16, v6

    iget-object v6, v13, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Source;->vram:[S

    and-int/lit8 v37, v36, 0x10

    const/16 v39, 0x10

    mul-int/lit8 v37, v37, 0x10

    add-int v1, v37, v1

    mul-int/lit16 v1, v1, 0x400

    and-int/lit8 v36, v36, 0xf

    const/16 v21, 0x40

    mul-int/lit8 v36, v36, 0x40

    add-int v1, v1, v36

    div-int/lit8 v36, v4, 0x4

    add-int v1, v1, v36

    aget-short v1, v6, v1

    const v6, 0xffff

    and-int/2addr v1, v6

    and-int/lit8 v4, v4, 0x3

    mul-int/lit8 v4, v4, 0x4

    shr-int/2addr v1, v4

    and-int/lit8 v4, v1, 0xf

    .line 132
    :goto_17
    aget v1, v26, v4

    if-nez v1, :cond_22

    move/from16 v4, v31

    const/16 v18, 0x1

    move/from16 v31, v5

    goto :goto_19

    :cond_22
    sub-int v4, v9, v12

    add-int v6, v4, v14

    sub-int v36, v32, v15

    add-int v37, v36, v0

    .line 133
    and-int/lit8 v40, v31, 0x40

    if-eqz v40, :cond_23

    add-int/2addr v4, v5

    const/16 v18, 0x1

    add-int/lit8 v4, v4, -0x1

    sub-int v6, v4, v14

    goto :goto_18

    :cond_23
    const/16 v18, 0x1

    :goto_18
    move/from16 v4, v31

    move/from16 v31, v5

    and-int/lit16 v5, v4, 0x80

    if-eqz v5, :cond_24

    add-int v36, v36, v3

    add-int/lit8 v36, v36, -0x1

    sub-int v37, v36, v0

    .line 134
    :cond_24
    if-eqz v25, :cond_25

    invoke-virtual/range {v35 .. v35}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    sub-int v6, v5, v6

    :cond_25
    invoke-virtual/range {v35 .. v35}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    mul-int v37, v37, v5

    add-int v37, v37, v6

    aput v1, v29, v37

    .line 128
    :goto_19
    add-int/lit8 v14, v14, 0x1

    move/from16 v6, v16

    move/from16 v5, v31

    move/from16 v1, v38

    move/from16 v31, v4

    move-object/from16 v16, v13

    move-object/from16 v13, v33

    move/from16 v4, p0

    goto/16 :goto_15

    :cond_26
    move/from16 v38, v1

    move/from16 p0, v4

    move-object/from16 v33, v13

    move-object/from16 v13, v16

    move/from16 v4, v31

    const/16 v18, 0x1

    const/16 v21, 0x40

    const/16 v39, 0x10

    move/from16 v31, v5

    move/from16 v16, v6

    add-int/lit8 v0, v0, 0x1

    move/from16 v31, v4

    move-object/from16 v16, v13

    move-object/from16 v13, v33

    move/from16 v4, p0

    goto/16 :goto_14

    .line 124
    :cond_27
    move-object/from16 v33, v13

    move-object/from16 v13, v16

    const/16 v18, 0x1

    const/16 v21, 0x40

    const/16 v39, 0x10

    add-int/lit8 v5, v28, 0x1

    move/from16 v1, p2

    move/from16 v6, v22

    move/from16 v4, v27

    move-object/from16 v3, v29

    move/from16 v10, v30

    move-object/from16 v13, v33

    move-object/from16 v0, v35

    goto/16 :goto_10

    .line 137
    :cond_28
    move-object/from16 v35, v0

    move/from16 p2, v1

    move-object/from16 v29, v3

    invoke-virtual/range {v35 .. v35}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v30

    invoke-virtual/range {v35 .. v35}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v33

    invoke-virtual/range {v35 .. v35}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v34

    const/4 v0, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    move-object/from16 v27, v35

    move-object/from16 v28, v29

    move/from16 v29, v0

    invoke-virtual/range {v27 .. v34}, Landroid/graphics/Bitmap;->setPixels([IIIIIII)V

    .line 138
    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Sprite;

    if-eqz v25, :cond_29

    move/from16 v1, p2

    neg-int v12, v1

    :cond_29
    move-object/from16 v1, v35

    invoke-direct {v0, v1, v12, v15}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$Sprite;-><init>(Landroid/graphics/Bitmap;II)V

    sget-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->sprites:Ljava/util/Map;

    move-object/from16 v3, v23

    invoke-interface {v1, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    monitor-exit v2

    return-object v0

    .line 122
    :cond_2a
    :goto_1a
    monitor-exit v2

    const/4 v1, 0x0

    return-object v1

    .line 113
    :cond_2b
    :goto_1b
    monitor-exit v2

    const/4 v1, 0x0

    return-object v1

    .line 110
    :cond_2c
    :goto_1c
    monitor-exit v2

    const/4 v1, 0x0

    return-object v1

    .line 108
    :cond_2d
    :goto_1d
    monitor-exit v2

    const/4 v1, 0x0

    return-object v1

    .line 139
    :goto_1e
    monitor-exit v2

    const/4 v1, 0x0

    return-object v1

    .line 100
    :cond_2e
    move-object v1, v4

    :goto_1f
    monitor-exit v2

    return-object v1

    .line 99
    :catchall_0
    move-exception v0

    monitor-exit v2

    throw v0
.end method

.method private static unpack([BI)[B
    .locals 13

    .line 63
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->word([BI)I

    move-result v0

    if-ltz v0, :cond_6

    const/high16 v1, 0x20000

    if-gt v0, v1, :cond_6

    .line 64
    new-array v1, v0, [B

    const/16 v2, 0x200

    new-array v2, v2, [B

    add-int/lit8 p1, p1, 0x4

    const/4 v3, 0x0

    const/16 v4, 0x1ee

    move v5, v3

    move v6, v5

    .line 65
    :goto_0
    if-ge v5, v0, :cond_4

    ushr-int/lit8 v6, v6, 0x1

    and-int/lit16 v7, v6, 0x100

    if-nez v7, :cond_0

    add-int/lit8 v6, p1, 0x1

    aget-byte p1, p0, p1

    and-int/lit16 p1, p1, 0xff

    const v7, 0xff00

    or-int/2addr p1, v7

    move v12, v6

    move v6, p1

    move p1, v12

    .line 66
    :cond_0
    and-int/lit8 v7, v6, 0x1

    if-eqz v7, :cond_1

    add-int/lit8 v7, p1, 0x1

    aget-byte p1, p0, p1

    add-int/lit8 v8, v5, 0x1

    aput-byte p1, v1, v5

    aput-byte p1, v2, v4

    add-int/lit8 v4, v4, 0x1

    and-int/lit16 v4, v4, 0x1ff

    move p1, v7

    move v5, v8

    goto :goto_0

    .line 67
    :cond_1
    add-int/lit8 v7, p1, 0x1

    aget-byte p1, p0, p1

    and-int/lit16 p1, p1, 0xff

    add-int/lit8 v8, v7, 0x1

    aget-byte v7, p0, v7

    and-int/lit16 v7, v7, 0xff

    and-int/lit16 v9, v7, 0xf0

    shl-int/lit8 v9, v9, 0x4

    or-int/2addr p1, v9

    and-int/lit8 v7, v7, 0xf

    add-int/lit8 v7, v7, 0x3

    .line 68
    move v9, v3

    :goto_1
    if-ge v9, v7, :cond_3

    add-int v10, p1, v9

    and-int/lit16 v10, v10, 0x1ff

    aget-byte v10, v2, v10

    if-ge v5, v0, :cond_2

    add-int/lit8 v11, v5, 0x1

    aput-byte v10, v1, v5

    aput-byte v10, v2, v4

    add-int/lit8 v4, v4, 0x1

    and-int/lit16 v4, v4, 0x1ff

    add-int/lit8 v9, v9, 0x1

    move v5, v11

    goto :goto_1

    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0

    :cond_3
    move p1, v8

    goto :goto_0

    .line 70
    :cond_4
    if-ne v5, v0, :cond_5

    return-object v1

    :cond_5
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0

    .line 63
    :cond_6
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0
.end method

.method public static update(Ljava/lang/Object;)V
    .locals 15

    .line 40
    const/4 v0, 0x7

    :try_start_0
    new-array v1, v0, [J

    fill-array-data v1, :array_0

    new-array v0, v0, [I

    fill-array-data v0, :array_1

    invoke-static {p0, v1, v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattleSupport;->batch(Ljava/lang/Object;[J[I)Ljava/util/Map;

    move-result-object v0

    .line 41
    const-wide/32 v1, 0x11c944

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    const-wide/32 v2, 0x1172b0

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v5, v2

    check-cast v5, [B

    const-wide/32 v2, 0x116fb0

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v6, v2

    check-cast v6, [B

    const-wide/32 v2, 0x38200

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v7, v2

    check-cast v7, [B

    const-wide/32 v2, 0x83800

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    const-wide/32 v3, 0x1172af

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [B

    .line 42
    if-eqz v1, :cond_9

    if-eqz v5, :cond_9

    if-eqz v6, :cond_9

    if-eqz v7, :cond_9

    if-eqz v2, :cond_9

    if-nez v3, :cond_0

    goto/16 :goto_4

    .line 43
    :cond_0
    const/4 v4, 0x0

    invoke-static {v1, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->half([BI)I

    move-result v1

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->area(I)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_8

    const-string v8, "E005"

    invoke-virtual {v1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1

    goto/16 :goto_3

    .line 44
    :cond_1
    const-wide/32 v8, 0x1381bc

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-interface {v0, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->update([B)V

    .line 45
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->partyBank:[B

    if-eqz v0, :cond_2

    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->partyDirectory:[B

    invoke-static {v2, v0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_2

    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->partyArea:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 46
    :cond_2
    nop

    .line 47
    const/16 v0, 0x20

    new-array v8, v0, [J

    new-array v9, v0, [I

    .line 48
    move v10, v4

    :goto_0
    const v11, 0x7c800

    if-ge v10, v0, :cond_3

    mul-int/lit16 v12, v10, 0x4000

    const v13, 0x83800

    add-int/2addr v13, v12

    int-to-long v13, v13

    aput-wide v13, v8, v10

    sub-int/2addr v11, v12

    const/16 v12, 0x4000

    invoke-static {v12, v11}, Ljava/lang/Math;->min(II)I

    move-result v11

    aput v11, v9, v10

    add-int/lit8 v10, v10, 0x1

    goto :goto_0

    .line 49
    :cond_3
    invoke-static {p0, v8, v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4BattleSupport;->batch(Ljava/lang/Object;[J[I)Ljava/util/Map;

    move-result-object p0

    new-array v10, v11, [B

    .line 50
    move v11, v4

    :goto_1
    if-ge v11, v0, :cond_6

    aget-wide v12, v8, v11

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    invoke-interface {p0, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, [B

    if-eqz v12, :cond_5

    array-length v13, v12

    aget v14, v9, v11

    if-eq v13, v14, :cond_4

    goto :goto_2

    :cond_4
    mul-int/lit16 v13, v11, 0x4000

    array-length v14, v12

    invoke-static {v12, v4, v10, v13, v14}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v11, v11, 0x1

    goto :goto_1

    :cond_5
    :goto_2
    return-void

    .line 51
    :cond_6
    sput-object v10, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->partyBank:[B

    sput-object v2, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->partyDirectory:[B

    sput-object v1, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->partyArea:Ljava/lang/String;

    .line 52
    const-class p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;

    monitor-enter p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->sprites:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->atlases:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 54
    :cond_7
    :try_start_2
    new-instance p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$State;

    sget-object v8, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->partyBank:[B

    aget-byte v0, v3, v4

    and-int/lit16 v9, v0, 0xff

    move-object v3, p0

    move-object v4, v1

    invoke-direct/range {v3 .. v9}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$State;-><init>(Ljava/lang/String;[B[B[B[BI)V

    sput-object p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$State;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_5

    .line 52
    :catchall_0
    move-exception v0

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v0

    .line 43
    :cond_8
    :goto_3
    const/4 p0, 0x0

    sput-object p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$State;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    return-void

    .line 42
    :cond_9
    :goto_4
    return-void

    .line 55
    :catch_0
    move-exception p0

    :goto_5
    nop

    .line 56
    return-void

    nop

    :array_0
    .array-data 8
        0x11c944
        0x1172b0
        0x116fb0
        0x38200
        0x83800
        0x1172af
        0x1381bc
    .end array-data

    :array_1
    .array-data 4
        0x4
        0x1900
        0x2f4
        0x600
        0x10
        0x1
        0x12
    .end array-data
.end method

.method public static useCatalogItem(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 9

    .line 191
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->state:Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$State;

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    .line 193
    :cond_0
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/16 v4, 0x20

    if-ge v3, v4, :cond_3

    .line 194
    mul-int/lit16 v4, v3, 0xc8

    :try_start_0
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$State;->npcs:[B

    add-int/lit8 v6, v4, 0x54

    aget-byte v5, v5, v6

    and-int/lit16 v5, v5, 0xff

    invoke-static {p0, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldMap;->containerKind(Ljava/lang/Object;I)I

    move-result v5

    if-gez v5, :cond_1

    goto :goto_1

    .line 195
    :cond_1
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$State;->npcs:[B

    add-int/lit8 v6, v4, 0xc

    invoke-static {v5, v6}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->word([BI)I

    move-result v5

    int-to-float v5, v5

    const/high16 v6, 0x46000000    # 8192.0f

    div-float/2addr v5, v6

    const-string v7, "X"

    invoke-static {p1, v7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->number(Ljava/lang/Object;Ljava/lang/String;)F

    move-result v7

    sub-float/2addr v5, v7

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    const/high16 v7, 0x40000000    # 2.0f

    cmpg-float v5, v5, v7

    if-gez v5, :cond_2

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$State;->npcs:[B

    add-int/lit8 v8, v4, 0x10

    invoke-static {v5, v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->word([BI)I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v6

    const-string v8, "Y"

    invoke-static {p1, v8}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->number(Ljava/lang/Object;Ljava/lang/String;)F

    move-result v8

    sub-float/2addr v5, v8

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    cmpg-float v5, v5, v7

    if-gez v5, :cond_2

    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors$State;->npcs:[B

    add-int/lit8 v4, v4, 0x14

    invoke-static {v5, v4}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->word([BI)I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v4, v6

    const-string v5, "Z"

    invoke-static {p1, v5}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->number(Ljava/lang/Object;Ljava/lang/String;)F

    move-result v5

    sub-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    cmpg-float v4, v4, v7

    if-gez v4, :cond_2

    return v2

    .line 193
    :cond_2
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 197
    :catch_0
    move-exception p0

    :cond_3
    nop

    .line 198
    return v1
.end method

.method private static word([BI)I
    .locals 1

    .line 35
    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->half([BI)I

    move-result v0

    add-int/lit8 p1, p1, 0x2

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/Bof4FieldActors;->half([BI)I

    move-result p0

    shl-int/lit8 p0, p0, 0x10

    or-int/2addr p0, v0

    return p0
.end method
