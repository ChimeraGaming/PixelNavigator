.class final Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapObject$Companion;
.super Ljava/lang/Object;
.source "LegacyOfGokuObjectCatalog.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapObject;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\"\n\u0002\u0010\u000e\n\u0002\u0008\u0003\u0008\u0082\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u0017\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008\u00a8\u0006\t"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapObject$Companion;",
        "",
        "<init>",
        "()V",
        "PICKUP_KINDS",
        "",
        "",
        "getPICKUP_KINDS",
        "()Ljava/util/Set;",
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


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapObject$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final getPICKUP_KINDS()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 41
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/legacyofgoku/LegacyOfGokuMapObject;->access$getPICKUP_KINDS$cp()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method
