.class final Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;
.super Ljava/lang/Object;
.source "OracleSeasonsTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Actor"
.end annotation


# instance fields
.field final health:I

.field final id:I

.field final kind:I

.field final maxHealth:I

.field final name:Ljava/lang/String;

.field final slot:I

.field final sourceKind:I

.field final subId:I

.field final x:I

.field final y:I


# direct methods
.method constructor <init>(IIIIIIILjava/lang/String;II)V
    .locals 0

    .line 1483
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1484
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->x:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->y:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->kind:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->sourceKind:I

    .line 1485
    iput p5, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->id:I

    iput p6, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->subId:I

    iput p7, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->slot:I

    iput-object p8, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->name:Ljava/lang/String;

    .line 1486
    iput p9, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->health:I

    iput p10, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->maxHealth:I

    return-void
.end method


# virtual methods
.method slotKey()I
    .locals 2

    .line 1487
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->sourceKind:I

    shl-int/lit8 v0, v0, 0x18

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->slot:I

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->id:I

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/zeldaoracleseasons/OracleSeasonsTrackingView$Actor;->subId:I

    or-int/2addr v0, v1

    return v0
.end method
