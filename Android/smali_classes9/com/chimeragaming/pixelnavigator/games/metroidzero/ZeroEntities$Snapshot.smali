.class public final Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;
.super Ljava/lang/Object;
.source "ZeroEntities.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities;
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
            "Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Actor;",
            ">;"
        }
    .end annotation
.end field

.field public final area:I

.field public final arm:J

.field public final armFlags:I

.field public final bg1:[B

.field public final body:J

.field public final clip:[B

.field public final clipHeight:I

.field public final clipWidth:I

.field public final effects:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Effect;",
            ">;"
        }
    .end annotation
.end field

.field public final graphics:[B

.field public final height:I

.field public final iram:[B

.field public final mothership:Z

.field public final palette:[B

.field public final pose:I

.field public final room:I

.field public final samusInfo:[B

.field public final screw:J

.field public final screwFlags:I

.field public final slope:I

.field public final width:I

.field public final x:F

.field public final y:F


# direct methods
.method constructor <init>(IIIIFFIIJJIJILjava/util/List;Ljava/util/List;[B[B[B[B[BII[BZ)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIIIFFIIJJIJI",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Actor;",
            ">;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Effect;",
            ">;[B[B[B[B[BII[BZ)V"
        }
    .end annotation

    .line 99
    move-object v0, p0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 100
    move v1, p1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;->area:I

    move v1, p2

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;->room:I

    move v1, p3

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;->width:I

    move v1, p4

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;->height:I

    move v1, p5

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;->x:F

    move v1, p6

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;->y:F

    move v1, p7

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;->pose:I

    move v1, p8

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;->slope:I

    move-wide v1, p9

    iput-wide v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;->body:J

    move-wide v1, p11

    iput-wide v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;->arm:J

    .line 101
    move/from16 v1, p13

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;->armFlags:I

    move-wide/from16 v1, p14

    iput-wide v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;->screw:J

    move/from16 v1, p16

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;->screwFlags:I

    invoke-static/range {p17 .. p17}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;->actors:Ljava/util/List;

    invoke-static/range {p18 .. p18}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;->effects:Ljava/util/List;

    .line 102
    move-object/from16 v1, p19

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;->samusInfo:[B

    move-object/from16 v1, p20

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;->iram:[B

    move-object/from16 v1, p21

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;->graphics:[B

    move-object/from16 v1, p22

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;->palette:[B

    move-object/from16 v1, p23

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;->clip:[B

    move/from16 v1, p24

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;->clipWidth:I

    move/from16 v1, p25

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;->clipHeight:I

    move-object/from16 v1, p26

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;->bg1:[B

    move/from16 v1, p27

    iput-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroEntities$Snapshot;->mothership:Z

    .line 103
    return-void
.end method
