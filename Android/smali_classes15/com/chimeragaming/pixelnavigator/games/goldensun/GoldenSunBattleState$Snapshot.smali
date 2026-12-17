.class public final Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Snapshot;
.super Ljava/lang/Object;
.source "GoldenSunBattleState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Snapshot"
.end annotation


# instance fields
.field public final arena:[B

.field public final backgroundPalette:[B

.field public final enemies:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Unit;",
            ">;"
        }
    .end annotation
.end field

.field public final group:I

.field public final identity:J

.field public final palette:[B

.field public final party:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Unit;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(JILjava/util/List;Ljava/util/List;[B[B[B)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JI",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Unit;",
            ">;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Unit;",
            ">;[B[B[B)V"
        }
    .end annotation

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Snapshot;->identity:J

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Snapshot;->group:I

    invoke-static {p4}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Snapshot;->enemies:Ljava/util/List;

    invoke-static {p5}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Snapshot;->party:Ljava/util/List;

    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Snapshot;->palette:[B

    iput-object p7, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Snapshot;->arena:[B

    iput-object p8, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunBattleState$Snapshot;->backgroundPalette:[B

    return-void
.end method
