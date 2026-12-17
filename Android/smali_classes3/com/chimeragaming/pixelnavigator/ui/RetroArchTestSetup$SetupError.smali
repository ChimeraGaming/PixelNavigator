.class final Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$SetupError;
.super Ljava/io/IOException;
.source "RetroArchTestSetup.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SetupError"
.end annotation


# instance fields
.field final code:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 50
    invoke-direct {p0, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchTestSetup$SetupError;->code:Ljava/lang/String;

    return-void
.end method
