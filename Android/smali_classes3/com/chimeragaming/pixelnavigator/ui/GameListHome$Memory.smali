.class final Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Memory;
.super Ljava/lang/Object;
.source "GameListHome.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/GameListHome;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Memory"
.end annotation


# instance fields
.field first:I

.field query:Ljava/lang/String;

.field top:I


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Memory;->query:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(Lcom/chimeragaming/pixelnavigator/ui/GameListHome$1;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/ui/GameListHome$Memory;-><init>()V

    return-void
.end method
