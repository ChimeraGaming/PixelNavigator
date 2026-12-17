.class final Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Soc;
.super Ljava/lang/Object;
.source "DawnOfSoulsState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Soc"
.end annotation


# static fields
.field static final NONE:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Soc;


# instance fields
.field final collected:I

.field final dungeon:I

.field final floor:I

.field final presence:I

.field final valid:Z


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 256
    new-instance v6, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Soc;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v1, -0x1

    const/4 v2, -0x1

    const/4 v3, 0x0

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Soc;-><init>(IIIIZ)V

    sput-object v6, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Soc;->NONE:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Soc;

    return-void
.end method

.method constructor <init>(IIIIZ)V
    .locals 0

    .line 258
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 259
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Soc;->dungeon:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Soc;->floor:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Soc;->presence:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Soc;->collected:I

    iput-boolean p5, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Soc;->valid:Z

    .line 260
    return-void
.end method

.method static decode([B[B)Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Soc;
    .locals 7

    .line 262
    const/4 v0, 0x0

    aget-byte v0, p0, v0

    and-int/lit16 v2, v0, 0xff

    const/4 v0, 0x1

    aget-byte p0, p0, v0

    and-int/lit16 v3, p0, 0xff

    .line 263
    const/4 p0, 0x4

    if-ge v2, p0, :cond_0

    const/16 v0, 0x28

    if-ge v3, v0, :cond_0

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Soc;

    const/4 v1, 0x2

    invoke-static {p1, v1}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->half([BI)I

    move-result v4

    invoke-static {p1, p0}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->half([BI)I

    move-result v5

    const/4 v6, 0x1

    move-object v1, v0

    invoke-direct/range {v1 .. v6}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Soc;-><init>(IIIIZ)V

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Soc;->NONE:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Soc;

    :goto_0
    return-object v0
.end method
