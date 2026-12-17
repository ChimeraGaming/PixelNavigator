.class final Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;
.super Ljava/lang/Object;
.source "TreJohtoMapAtlas.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CachedWindow"
.end annotation


# instance fields
.field final activeKey:I

.field final bitmap:Landroid/graphics/Bitmap;

.field final component:I

.field final left:I

.field final top:I


# direct methods
.method constructor <init>(Landroid/graphics/Bitmap;IIII)V
    .locals 0

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 96
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;->bitmap:Landroid/graphics/Bitmap;

    .line 97
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;->component:I

    .line 98
    iput p3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;->activeKey:I

    .line 99
    iput p4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;->left:I

    .line 100
    iput p5, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapAtlas$CachedWindow;->top:I

    .line 101
    return-void
.end method
