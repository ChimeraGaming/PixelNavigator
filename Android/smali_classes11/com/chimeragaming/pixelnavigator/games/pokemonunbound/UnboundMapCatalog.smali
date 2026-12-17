.class public final Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapCatalog;
.super Ljava/lang/Object;
.source "UnboundMapCatalog.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nUnboundMapCatalog.kt\nKotlin\n*S Kotlin\n*F\n+ 1 UnboundMapCatalog.kt\ncom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapCatalog\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,8:1\n1#2:9\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0010\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0006\u001a\u00020\u0007\u00a8\u0006\u0008"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapCatalog;",
        "",
        "<init>",
        "()V",
        "path",
        "",
        "location",
        "Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;",
        "app_debug"
    }
    k = 0x1
    mv = {
        0x2,
        0x0,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final INSTANCE:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapCatalog;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapCatalog;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapCatalog;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapCatalog;->INSTANCE:Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundMapCatalog;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final path(Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;)Ljava/lang/String;
    .locals 5
    .param p1, "location"    # Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;

    const-string v0, "location"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 6
    nop

    .line 4
    invoke-virtual {p1}, Lcom/chimeragaming/pixelnavigator/games/pokemonunbound/UnboundLocation;->getLayoutOffset()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 5
    move-object v1, v0

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    .line 9
    .local v1, "it":I
    const/4 v2, 0x0

    .line 5
    .local v2, "$i$a$-takeIf-UnboundMapCatalog$path$1":I
    if-ltz v1, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    .end local v1    # "it":I
    .end local v2    # "$i$a$-takeIf-UnboundMapCatalog$path$1":I
    :goto_0
    const/4 v1, 0x0

    if-eqz v3, :cond_1

    goto :goto_1

    :cond_1
    move-object v0, v1

    .line 6
    :goto_1
    if-eqz v0, :cond_2

    .line 4
    nop

    .line 6
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    .line 9
    .local v0, "it":I
    const/4 v1, 0x0

    .line 6
    .local v1, "$i$a$-let-UnboundMapCatalog$path$2":I
    const/16 v2, 0x10

    invoke-static {v2}, Lkotlin/text/CharsKt;->checkRadix(I)I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Integer;->toString(II)Ljava/lang/String;

    move-result-object v2

    const-string v3, "toString(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v3, 0x6

    const/16 v4, 0x30

    invoke-static {v2, v3, v4}, Lkotlin/text/StringsKt;->padStart(Ljava/lang/String;IC)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "games/pokemon_unbound/maps/layout_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".png"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .end local v0    # "it":I
    .end local v1    # "$i$a$-let-UnboundMapCatalog$path$2":I
    :cond_2
    return-object v1
.end method
