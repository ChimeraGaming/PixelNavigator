.class final Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Snapshot;
.super Ljava/lang/Object;
.source "CrownNightShade.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Snapshot"
.end annotation


# instance fields
.field final colors:[[I

.field final filter:I

.field final revision:I


# direct methods
.method constructor <init>([[III)V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Snapshot;->colors:[[I

    .line 43
    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Snapshot;->filter:I

    .line 44
    iput p3, p0, Lcom/chimeragaming/pixelnavigator/ui/CrownNightShade$Snapshot;->revision:I

    .line 45
    return-void
.end method
