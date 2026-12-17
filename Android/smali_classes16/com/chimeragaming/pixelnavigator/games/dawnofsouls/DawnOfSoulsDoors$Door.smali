.class final Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsDoors$Door;
.super Ljava/lang/Object;
.source "DawnOfSoulsDoors.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsDoors;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Door"
.end annotation


# instance fields
.field final frame:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$Frame;

.field final x:I

.field final y:I


# direct methods
.method constructor <init>(IILcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$Frame;)V
    .locals 0

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsDoors$Door;->x:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsDoors$Door;->y:I

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsDoors$Door;->frame:Lcom/chimeragaming/pixelnavigator/games/dawnofsouls/DawnOfSoulsAtlas$Frame;

    return-void
.end method
