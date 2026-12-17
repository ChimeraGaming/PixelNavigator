.class final Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Definition;
.super Ljava/lang/Object;
.source "FusionSprites.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Definition"
.end annotation


# instance fields
.field final damage:I

.field final maxHp:I

.field final name:Ljava/lang/String;

.field final weakness:I


# direct methods
.method constructor <init>(Ljava/lang/String;III)V
    .locals 0

    .line 161
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Definition;->name:Ljava/lang/String;

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Definition;->maxHp:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Definition;->damage:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/metroidfusion/FusionSprites$Definition;->weakness:I

    return-void
.end method
