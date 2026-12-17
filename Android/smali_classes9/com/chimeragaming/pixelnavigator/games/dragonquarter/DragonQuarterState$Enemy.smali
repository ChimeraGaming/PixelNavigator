.class public final Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Enemy;
.super Ljava/lang/Object;
.source "DragonQuarterState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Enemy"
.end annotation


# instance fields
.field public hp:I

.field public final id:I

.field public level:I

.field public maxHp:I

.field public name:Ljava/lang/String;

.field public final slot:I

.field public final stats:J


# direct methods
.method constructor <init>(IIJ)V
    .locals 1

    .line 91
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 90
    const-string v0, ""

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Enemy;->name:Ljava/lang/String;

    .line 91
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Enemy;->slot:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Enemy;->id:I

    iput-wide p3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquarter/DragonQuarterState$Enemy;->stats:J

    return-void
.end method
