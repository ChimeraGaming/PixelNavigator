.class final Lcom/chimeragaming/pixelnavigator/ui/LibraryOrder$NamedEntry;
.super Ljava/lang/Object;
.source "LibraryOrder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/LibraryOrder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "NamedEntry"
.end annotation


# instance fields
.field final name:Ljava/lang/String;

.field final value:Ljava/lang/Object;


# direct methods
.method constructor <init>(Ljava/lang/Object;Ljava/lang/String;)V
    .locals 0

    .line 139
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 140
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/LibraryOrder$NamedEntry;->value:Ljava/lang/Object;

    .line 141
    iput-object p2, p0, Lcom/chimeragaming/pixelnavigator/ui/LibraryOrder$NamedEntry;->name:Ljava/lang/String;

    .line 142
    return-void
.end method
