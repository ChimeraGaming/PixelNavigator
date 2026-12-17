.class public final Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;
.super Ljava/lang/Object;
.source "PokemonRamReader.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Item"
.end annotation


# instance fields
.field public final description:Ljava/lang/String;

.field public final id:I

.field public final name:Ljava/lang/String;

.field public final quantity:I


# direct methods
.method constructor <init>(IILjava/lang/String;)V
    .locals 1

    .line 43
    const-string v0, ""

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;-><init>(IILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method constructor <init>(IILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->id:I

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->quantity:I

    iput-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->name:Ljava/lang/String;

    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonRamReader$Item;->description:Ljava/lang/String;

    return-void
.end method
