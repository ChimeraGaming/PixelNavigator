.class final Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Definition;
.super Ljava/lang/Object;
.source "ZeroSprites.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Definition"
.end annotation


# instance fields
.field final damage:I

.field final item:Z

.field final maxHp:I

.field final name:Ljava/lang/String;

.field final weakness:I


# direct methods
.method constructor <init>(Ljava/lang/String;IIIZ)V
    .locals 0

    .line 162
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Definition;->name:Ljava/lang/String;

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Definition;->maxHp:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Definition;->damage:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Definition;->weakness:I

    iput-boolean p5, p0, Lcom/chimeragaming/pixelnavigator/games/metroidzero/ZeroSprites$Definition;->item:Z

    return-void
.end method
