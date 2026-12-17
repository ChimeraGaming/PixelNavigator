.class public final Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;
.super Ljava/lang/Object;
.source "PokemonRamReader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Pocket"
.end annotation


# instance fields
.field public final items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;",
            ">;"
        }
    .end annotation
.end field

.field public final name:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;->items:Ljava/util/List;

    .line 49
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Pocket;->name:Ljava/lang/String;

    return-void
.end method
