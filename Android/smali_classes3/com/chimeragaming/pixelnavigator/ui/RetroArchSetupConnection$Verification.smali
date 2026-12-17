.class final Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$Verification;
.super Ljava/lang/Object;
.source "RetroArchSetupConnection.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Verification"
.end annotation


# instance fields
.field final contentless:Z

.field final error:Ljava/lang/String;


# direct methods
.method private constructor <init>(Ljava/lang/String;Z)V
    .locals 0

    .line 139
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 140
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$Verification;->error:Ljava/lang/String;

    .line 141
    iput-boolean p2, p0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$Verification;->contentless:Z

    .line 142
    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;ZLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$1;)V
    .locals 0

    .line 135
    invoke-direct {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$Verification;-><init>(Ljava/lang/String;Z)V

    return-void
.end method

.method static synthetic access$100(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$Verification;
    .locals 0

    .line 135
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$Verification;->failed(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$Verification;

    move-result-object p0

    return-object p0
.end method

.method private static failed(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$Verification;
    .locals 2

    .line 144
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$Verification;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupConnection$Verification;-><init>(Ljava/lang/String;Z)V

    return-object v0
.end method
