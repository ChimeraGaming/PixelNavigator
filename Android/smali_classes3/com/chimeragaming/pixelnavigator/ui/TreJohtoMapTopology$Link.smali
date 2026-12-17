.class final Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Link;
.super Ljava/lang/Object;
.source "TreJohtoMapTopology.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Link"
.end annotation


# instance fields
.field final direction:Ljava/lang/String;

.field final offset:I

.field final source:I

.field final target:I


# direct methods
.method constructor <init>(IILjava/lang/String;I)V
    .locals 0

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Link;->source:I

    .line 47
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Link;->target:I

    .line 48
    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Link;->direction:Ljava/lang/String;

    .line 49
    iput p4, p0, Lcom/chimeragaming/pixelnavigator/ui/TreJohtoMapTopology$Link;->offset:I

    .line 50
    return-void
.end method
