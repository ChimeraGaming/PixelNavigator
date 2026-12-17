.class final Lcom/chimeragaming/pixelnavigator/ui/RomVersions$Download;
.super Ljava/lang/Object;
.source "RomVersions.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/RomVersions;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Download"
.end annotation


# instance fields
.field final game:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field final version:Lcom/chimeragaming/pixelnavigator/ui/RomVersions$Version;


# direct methods
.method constructor <init>(Ljava/lang/Object;Lcom/chimeragaming/pixelnavigator/ui/RomVersions$Version;)V
    .locals 1

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/RomVersions$Download;->game:Ljava/lang/ref/WeakReference;

    .line 47
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/RomVersions$Download;->version:Lcom/chimeragaming/pixelnavigator/ui/RomVersions$Version;

    .line 48
    return-void
.end method
