.class public final Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;
.super Ljava/lang/Object;
.source "Bof2GbaState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Snapshot"
.end annotation


# instance fields
.field public final actorPool:[B

.field public final areaId:I

.field public final frame:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;

.field public final globalPaletteByte:I

.field public final io:[B

.field public final itemFlags:[B

.field public final landmarkPool:[B

.field public final monochrome:Ljava/lang/Boolean;

.field public final oam:[B

.field public final palette:[B

.field public final playerFootX:I

.field public final playerFootY:I

.field public final playerOamSlot:I

.field public final specialActors:[B

.field public final spriteResources:[B

.field public final vram:[B

.field public final worldX:F

.field public final worldY:F


# direct methods
.method constructor <init>(IFFIIILcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;[B[B[B[B[B[B[B[B[BI)V
    .locals 2

    .line 497
    move-object v0, p0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 498
    move v1, p1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->areaId:I

    move v1, p2

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->worldX:F

    move v1, p3

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->worldY:F

    .line 499
    move v1, p4

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->playerFootX:I

    move v1, p5

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->playerFootY:I

    move v1, p6

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->playerOamSlot:I

    .line 500
    invoke-virtual {p7}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;->monochrome()Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->monochrome:Ljava/lang/Boolean;

    .line 501
    move-object v1, p7

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->frame:Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaNativeFrame;

    move-object v1, p8

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->io:[B

    move-object v1, p9

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->palette:[B

    move-object v1, p10

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->vram:[B

    move-object v1, p11

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->oam:[B

    .line 502
    move-object v1, p12

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->actorPool:[B

    move-object v1, p13

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->specialActors:[B

    .line 503
    move-object/from16 v1, p14

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->spriteResources:[B

    .line 504
    move-object/from16 v1, p15

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->landmarkPool:[B

    move-object/from16 v1, p16

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->itemFlags:[B

    .line 505
    move/from16 v1, p17

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaState$Snapshot;->globalPaletteByte:I

    .line 506
    return-void
.end method
