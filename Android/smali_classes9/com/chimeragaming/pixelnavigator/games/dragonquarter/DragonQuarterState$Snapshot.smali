.class public final Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Snapshot;
.super Ljava/lang/Object;
.source "DragonQuarterState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Snapshot"
.end annotation


# instance fields
.field public final actors:[B

.field public final elevation:F

.field public final enemies:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Enemy;",
            ">;"
        }
    .end annotation
.end field

.field public final forwardX:F

.field public final forwardZ:F

.field public final geometry:[[B

.field public final mode:I

.field public final pitch:F

.field public final sampledAt:J

.field public final x:F

.field public final z:F


# direct methods
.method constructor <init>(I[BLjava/util/List;FFFFFF[B[BJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I[B",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Enemy;",
            ">;FFFFFF[B[BJ)V"
        }
    .end annotation

    .line 96
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 97
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Snapshot;->mode:I

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Snapshot;->actors:[B

    invoke-static {p3}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Snapshot;->enemies:Ljava/util/List;

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Snapshot;->x:F

    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Snapshot;->elevation:F

    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Snapshot;->z:F

    .line 98
    iput p7, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Snapshot;->forwardX:F

    iput p8, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Snapshot;->pitch:F

    iput p9, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Snapshot;->forwardZ:F

    filled-new-array {p10, p11}, [[B

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Snapshot;->geometry:[[B

    iput-wide p12, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Snapshot;->sampledAt:J

    .line 99
    return-void
.end method
