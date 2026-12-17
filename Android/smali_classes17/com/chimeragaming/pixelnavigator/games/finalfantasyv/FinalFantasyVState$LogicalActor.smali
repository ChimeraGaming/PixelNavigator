.class public final Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$LogicalActor;
.super Ljava/lang/Object;
.source "FinalFantasyVState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "LogicalActor"
.end annotation


# instance fields
.field public final authoredFlags:I

.field public final cachedGraphicsWord:I

.field public final definitionOffset:I

.field public final direction:I

.field public final eventId:I

.field public final flags:I

.field public final graphicsWord:I

.field public final index:I

.field public final movement:I

.field public final pose:I

.field public final raw:[B

.field public final tick:I

.field public final visibility:I

.field public final worldX:F

.field public final worldY:F


# direct methods
.method constructor <init>(I[B)V
    .locals 1

    .line 209
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 210
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$LogicalActor;->index:I

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$LogicalActor;->raw:[B

    const/4 p1, 0x0

    invoke-static {p2, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result p1

    int-to-float p1, p1

    const/high16 v0, 0x41800000    # 16.0f

    div-float/2addr p1, v0

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$LogicalActor;->worldX:F

    const/4 p1, 0x2

    invoke-static {p2, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result p1

    int-to-float p1, p1

    div-float/2addr p1, v0

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$LogicalActor;->worldY:F

    const/4 p1, 0x4

    aget-byte p1, p2, p1

    and-int/lit16 p1, p1, 0xff

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$LogicalActor;->direction:I

    .line 211
    const/4 p1, 0x5

    aget-byte p1, p2, p1

    and-int/lit16 p1, p1, 0xff

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$LogicalActor;->pose:I

    const/4 p1, 0x6

    aget-byte p1, p2, p1

    and-int/lit16 p1, p1, 0xff

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$LogicalActor;->flags:I

    const/4 p1, 0x7

    aget-byte p1, p2, p1

    and-int/lit16 p1, p1, 0xff

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$LogicalActor;->authoredFlags:I

    const/16 p1, 0x8

    invoke-static {p2, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$LogicalActor;->eventId:I

    const/16 p1, 0xa

    invoke-static {p2, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$LogicalActor;->graphicsWord:I

    const/16 p1, 0xc

    invoke-static {p2, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$LogicalActor;->cachedGraphicsWord:I

    .line 212
    const/16 p1, 0xe

    aget-byte p1, p2, p1

    and-int/lit16 p1, p1, 0xff

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$LogicalActor;->visibility:I

    const/16 p1, 0xf

    aget-byte p1, p2, p1

    and-int/lit16 p1, p1, 0xff

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$LogicalActor;->tick:I

    const/16 p1, 0x10

    invoke-static {p2, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$LogicalActor;->movement:I

    const/16 p1, 0x12

    invoke-static {p2, p1}, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState;->half([BI)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/finalfantasyv/FinalFantasyVState$LogicalActor;->definitionOffset:I

    .line 213
    return-void
.end method
