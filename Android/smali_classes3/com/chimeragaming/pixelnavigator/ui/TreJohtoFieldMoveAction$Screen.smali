.class final Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoveAction$Screen;
.super Ljava/lang/Object;
.source "TreJohtoFieldMoveAction.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoveAction;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Screen"
.end annotation


# instance fields
.field final kind:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

.field final pixels:[I


# direct methods
.method constructor <init>(Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;[I)V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoveAction$Screen;->kind:Lcom/chimeragaming/pixelnavigator/ui/TreJohtoNativeMenuDetector$Kind;

    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoFieldMoveAction$Screen;->pixels:[I

    return-void
.end method
