.class final Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;
.super Ljava/lang/Object;
.source "GameFamiliesHome.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Family"
.end annotation


# instance fields
.field final id:Ljava/lang/String;

.field final logo:Ljava/lang/String;

.field final name:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;->id:Ljava/lang/String;

    .line 70
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;->name:Ljava/lang/String;

    .line 71
    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/GameFamiliesHome$Family;->logo:Ljava/lang/String;

    .line 72
    return-void
.end method
