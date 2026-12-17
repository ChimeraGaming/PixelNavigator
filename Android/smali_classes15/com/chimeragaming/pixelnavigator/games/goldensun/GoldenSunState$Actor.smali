.class public final Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;
.super Ljava/lang/Object;
.source "GoldenSunState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Actor"
.end annotation


# instance fields
.field public final flip:Z

.field public final height:I

.field public final layers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Layer;",
            ">;"
        }
    .end annotation
.end field

.field public final nativeFrame:Z

.field public final obj8bpp:Z

.field public final objTile:I

.field public final offsetX:I

.field public final offsetY:I

.field public final player:Z

.field public final priority:I

.field public final rotation:I

.field public final scaleX:F

.field public final scaleY:F

.field public final semi:Z

.field public final shadow:Z

.field public final shadowY:F

.field public final width:I

.field public final x:F

.field public final y:F


# direct methods
.method constructor <init>(FFIIIIFFIZIZLjava/util/List;ZFZIZZ)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(FFIIIIFFIZIZ",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Layer;",
            ">;ZFZIZZ)V"
        }
    .end annotation

    .line 191
    move-object v0, p0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 192
    move v1, p1

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->x:F

    move v1, p2

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->y:F

    move v1, p3

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->width:I

    move v1, p4

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->height:I

    move v1, p5

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->offsetX:I

    move v1, p6

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->offsetY:I

    move v1, p7

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->scaleX:F

    move v1, p8

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->scaleY:F

    move v1, p9

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->rotation:I

    move v1, p10

    iput-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->flip:Z

    move v1, p11

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->priority:I

    move v1, p12

    iput-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->player:Z

    move-object v1, p13

    iput-object v1, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->layers:Ljava/util/List;

    move/from16 v1, p14

    iput-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->shadow:Z

    move/from16 v1, p15

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->shadowY:F

    move/from16 v1, p16

    iput-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->semi:Z

    move/from16 v1, p17

    iput v1, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->objTile:I

    move/from16 v1, p18

    iput-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->obj8bpp:Z

    move/from16 v1, p19

    iput-boolean v1, v0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Actor;->nativeFrame:Z

    .line 193
    return-void
.end method
