.class final Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState$Selection;
.super Ljava/lang/Object;
.source "DawnOfSoulsTitleState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Selection"
.end annotation


# instance fields
.field final id:I

.field final name:Ljava/lang/String;


# direct methods
.method constructor <init>(I)V
    .locals 3

    .line 73
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState$Selection;->id:I

    const-string v0, "Final Fantasy II"

    const-string v1, "Bestiary"

    const-string v2, "Final Fantasy I"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    aget-object p1, v0, p1

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsTitleState$Selection;->name:Ljava/lang/String;

    return-void
.end method
