.class final Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog$Companion;
.super Ljava/lang/Object;
.source "BreathOfFireIVMapCatalog.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000$\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\"\n\u0002\u0008\u0003\u0008\u0082\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u0011\u0010\u0008\u001a\u00020\t\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0017\u0010\u000c\u001a\u0008\u0012\u0004\u0012\u00020\u00050\r\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000f\u00a8\u0006\u0010"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog$Companion;",
        "",
        "<init>",
        "()V",
        "GAME_ID",
        "",
        "MAP_ROOT",
        "CATALOG_PATH",
        "AREA_KEY",
        "Lkotlin/text/Regex;",
        "getAREA_KEY",
        "()Lkotlin/text/Regex;",
        "PROJECTIONS",
        "",
        "getPROJECTIONS",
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

    .line 96
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    invoke-direct {p0}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final getAREA_KEY()Lkotlin/text/Regex;
    .locals 1

    .line 100
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;->access$getAREA_KEY$cp()Lkotlin/text/Regex;

    move-result-object v0

    return-object v0
.end method

.method public final getPROJECTIONS()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 101
    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/breathoffireiv/BreathOfFireIVMapCatalog;->access$getPROJECTIONS$cp()Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method
