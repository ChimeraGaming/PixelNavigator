.class public final Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;
.super Ljava/lang/Object;
.source "FusionEntities.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Snapshot"
.end annotation


# instance fields
.field public final actors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Actor;",
            ">;"
        }
    .end annotation
.end field

.field public final area:I

.field public final arm:J

.field public final armFlags:I

.field public final armX:I

.field public final armY:I

.field public final body:J

.field public final clip:[B

.field public final clipHeight:I

.field public final clipWidth:I

.field public final collected:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Tank;",
            ">;"
        }
    .end annotation
.end field

.field public final effects:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Effect;",
            ">;"
        }
    .end annotation
.end field

.field public final graphics:[B

.field public final height:I

.field public final palette:[B

.field public final pose:I

.field public final room:I

.field public final samusInfo:[B

.field public final slope:I

.field public final width:I

.field public final x:F

.field public final y:F


# direct methods
.method constructor <init>(IIIIFFIIJJIIILjava/util/List;Ljava/util/List;Ljava/util/List;[B[B[B[BII)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIIIFFIIJJIII",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Actor;",
            ">;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Effect;",
            ">;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Tank;",
            ">;[B[B[B[BII)V"
        }
    .end annotation

    .line 110
    move-object v0, p0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 111
    move v1, p1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->area:I

    move v1, p2

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->room:I

    move v1, p3

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->width:I

    move v1, p4

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->height:I

    move v1, p5

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->x:F

    move v1, p6

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->y:F

    move v1, p7

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->pose:I

    move v1, p8

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->slope:I

    .line 112
    move-wide v1, p9

    iput-wide v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->body:J

    move-wide v1, p11

    iput-wide v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->arm:J

    move/from16 v1, p13

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->armFlags:I

    move/from16 v1, p14

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->armX:I

    move/from16 v1, p15

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->armY:I

    invoke-static/range {p16 .. p16}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->actors:Ljava/util/List;

    .line 113
    invoke-static/range {p17 .. p17}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->effects:Ljava/util/List;

    move-object/from16 v1, p19

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->samusInfo:[B

    .line 114
    invoke-static/range {p18 .. p18}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->collected:Ljava/util/List;

    .line 115
    move-object/from16 v1, p20

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->graphics:[B

    move-object/from16 v1, p21

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->palette:[B

    move-object/from16 v1, p22

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->clip:[B

    move/from16 v1, p23

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->clipWidth:I

    move/from16 v1, p24

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionEntities$Snapshot;->clipHeight:I

    .line 116
    return-void
.end method
