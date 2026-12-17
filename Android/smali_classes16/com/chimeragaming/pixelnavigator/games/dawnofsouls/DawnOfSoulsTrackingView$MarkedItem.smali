.class final Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView$MarkedItem;
.super Ljava/lang/Object;
.source "DawnOfSoulsTrackingView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "MarkedItem"
.end annotation


# instance fields
.field final collected:Z

.field final item:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems$Item;


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems$Item;Z)V
    .locals 0

    .line 260
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView$MarkedItem;->item:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsItems$Item;

    iput-boolean p2, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTrackingView$MarkedItem;->collected:Z

    return-void
.end method
