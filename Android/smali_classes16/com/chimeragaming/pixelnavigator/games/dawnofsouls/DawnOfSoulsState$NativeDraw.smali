.class final Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$NativeDraw;
.super Ljava/lang/Object;
.source "DawnOfSoulsState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "NativeDraw"
.end annotation


# instance fields
.field final actor:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;

.field final bucket:I

.field call:I

.field final children:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$NativeDraw;",
            ">;"
        }
    .end annotation
.end field

.field final key:I


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;[B)V
    .locals 1

    .line 149
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 148
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$NativeDraw;->children:Ljava/util/List;

    .line 150
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$NativeDraw;->actor:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;

    iget-boolean v0, p1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;->player:Z

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    iget p1, p1, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$Actor;->slot:I

    mul-int/lit16 p1, p1, 0xac

    add-int/lit16 p1, p1, 0x9c

    .line 151
    :goto_0
    add-int/lit8 v0, p1, 0x60

    invoke-static {p2, v0}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->integer([BI)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$NativeDraw;->bucket:I

    add-int/lit8 p1, p1, 0x44

    invoke-static {p2, p1}, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState;->integer([BI)I

    move-result p1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsState$NativeDraw;->key:I

    .line 152
    return-void
.end method
