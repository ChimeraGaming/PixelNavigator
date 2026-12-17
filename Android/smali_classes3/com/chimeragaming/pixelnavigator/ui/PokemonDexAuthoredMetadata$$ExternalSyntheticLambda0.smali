.class public final synthetic Lcom/chimeragaming/pixelnavigator/ui/PokemonDexAuthoredMetadata$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic f$0:Ljava/lang/reflect/Method;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/reflect/Method;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexAuthoredMetadata$$ExternalSyntheticLambda0;->f$0:Ljava/lang/reflect/Method;

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexAuthoredMetadata$$ExternalSyntheticLambda0;->f$0:Ljava/lang/reflect/Method;

    invoke-static {v0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/PokemonDexAuthoredMetadata;->lambda$order$0(Ljava/lang/reflect/Method;Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p1

    return p1
.end method
