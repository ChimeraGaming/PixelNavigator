.class final Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$ItemInfo;
.super Ljava/lang/Object;
.source "PokemonRamReader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ItemInfo"
.end annotation


# instance fields
.field final description:Ljava/lang/String;

.field final name:Ljava/lang/String;

.field final pocket:I


# direct methods
.method constructor <init>(Ljava/lang/String;I)V
    .locals 1

    .line 1000
    const-string v0, ""

    invoke-direct {p0, p1, p2, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$ItemInfo;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method

.method constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0

    .line 1000
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$ItemInfo;->name:Ljava/lang/String;

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$ItemInfo;->pocket:I

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$ItemInfo;->description:Ljava/lang/String;

    return-void
.end method
