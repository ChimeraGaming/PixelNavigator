.class public final Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Layer;
.super Ljava/lang/Object;
.source "GoldenSunState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Layer"
.end annotation


# instance fields
.field final entry:J

.field public frame:J

.field public final priority:I

.field public final swap:I


# direct methods
.method constructor <init>(JII)V
    .locals 0

    .line 188
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Layer;->entry:J

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Layer;->swap:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/goldensun/GoldenSunState$Layer;->priority:I

    return-void
.end method
