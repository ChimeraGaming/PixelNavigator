.class final Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Link;
.super Ljava/lang/Object;
.source "PrecursorWorldView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Link"
.end annotation


# instance fields
.field final first:Ljava/lang/String;

.field final second:Ljava/lang/String;

.field final warp:Z


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Link;->first:Ljava/lang/String;

    .line 71
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Link;->second:Ljava/lang/String;

    .line 72
    iput-boolean p3, p0, Lcom/chimeragaming/pixelnavigator/games/jak/PrecursorWorldView$Link;->warp:Z

    .line 73
    return-void
.end method
