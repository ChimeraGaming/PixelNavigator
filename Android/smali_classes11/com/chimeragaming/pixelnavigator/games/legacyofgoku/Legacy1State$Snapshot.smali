.class public final Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Snapshot;
.super Ljava/lang/Object;
.source "Legacy1State.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Snapshot"
.end annotation


# instance fields
.field public final actors:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;",
            ">;"
        }
    .end annotation
.end field

.field public final height:I

.field public final map:I

.field public final player:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;

.field public final width:I


# direct methods
.method constructor <init>(IIILcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(III",
            "Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;",
            ">;)V"
        }
    .end annotation

    .line 94
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Snapshot;->map:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Snapshot;->width:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Snapshot;->height:I

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Snapshot;->player:Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Actor;

    invoke-static {p5}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/Legacy1State$Snapshot;->actors:Ljava/util/List;

    return-void
.end method
