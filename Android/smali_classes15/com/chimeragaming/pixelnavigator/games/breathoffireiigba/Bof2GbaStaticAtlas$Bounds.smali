.class final Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;
.super Ljava/lang/Object;
.source "Bof2GbaStaticAtlas.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Bounds"
.end annotation


# instance fields
.field final bottom:I

.field final left:I

.field final precise:Z

.field final right:I

.field final top:I


# direct methods
.method constructor <init>(IIIIZ)V
    .locals 0

    .line 416
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 417
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;->left:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;->top:I

    iput p3, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;->right:I

    iput p4, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;->bottom:I

    .line 418
    iput-boolean p5, p0, Lcom/chimeragaming/pixelnavigator/games/breathoffireiigba/Bof2GbaStaticAtlas$Bounds;->precise:Z

    .line 419
    return-void
.end method
