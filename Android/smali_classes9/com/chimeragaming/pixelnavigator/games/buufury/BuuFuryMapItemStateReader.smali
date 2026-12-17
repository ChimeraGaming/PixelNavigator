.class public final Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemStateReader;
.super Ljava/lang/Object;
.source "BuuFuryMapItemStateReader.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemStateReader$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nBuuFuryMapItemStateReader.kt\nKotlin\n*S Kotlin\n*F\n+ 1 BuuFuryMapItemStateReader.kt\ncom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemStateReader\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,30:1\n1#2:31\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0018\u0000 \n2\u00020\u0001:\u0001\nB\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u001a\u0010\u0006\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u00072\u000c\u0010\t\u001a\u0008\u0012\u0004\u0012\u00020\u00080\u0007R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000b"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemStateReader;",
        "",
        "client",
        "Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;",
        "<init>",
        "(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V",
        "unclaimed",
        "",
        "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;",
        "items",
        "Companion",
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
.field public static final Companion:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemStateReader$Companion;

.field public static final FIELD_FLAGS:J = 0x30010bdL


# instance fields
.field private final client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemStateReader$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemStateReader$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemStateReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemStateReader$Companion;

    return-void
.end method

.method public constructor <init>(Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;)V
    .locals 1
    .param p1, "client"    # Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    const-string v0, "client"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemStateReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    return-void
.end method


# virtual methods
.method public final unclaimed(Ljava/util/List;)Ljava/util/List;
    .locals 5
    .param p1, "items"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;",
            ">;"
        }
    .end annotation

    const-string v0, "items"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 8
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 9
    :cond_0
    move-object v0, p1

    check-cast v0, Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;

    .line 31
    .local v1, "it":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;
    const/4 v2, 0x0

    .line 9
    .local v2, "$i$a$-maxOf-BuuFuryMapItemStateReader$unclaimed$highestFlag$1":I
    invoke-virtual {v1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;->getFlag()I

    move-result v1

    .end local v1    # "it":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;
    .end local v2    # "$i$a$-maxOf-BuuFuryMapItemStateReader$unclaimed$highestFlag$1":I
    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;

    .line 31
    .local v2, "it":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;
    const/4 v3, 0x0

    .line 9
    .local v3, "$i$a$-maxOf-BuuFuryMapItemStateReader$unclaimed$highestFlag$1":I
    invoke-virtual {v2}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;->getFlag()I

    move-result v2

    .end local v2    # "it":Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemDefinition;
    .end local v3    # "$i$a$-maxOf-BuuFuryMapItemStateReader$unclaimed$highestFlag$1":I
    if-ge v1, v2, :cond_1

    move v1, v2

    goto :goto_0

    :cond_2
    move v0, v1

    .line 10
    .local v0, "highestFlag":I
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemStateReader;->client:Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;

    div-int/lit8 v2, v0, 0x8

    add-int/lit8 v2, v2, 0x1

    const-wide/32 v3, 0x30010bd

    invoke-virtual {v1, v3, v4, v2}, Lcom/chimeragaming/pixelnavigator/emulation/RetroArchMemoryClient;->read(JI)[B

    move-result-object v1

    if-nez v1, :cond_3

    return-object p1

    .line 11
    .local v1, "flags":[B
    :cond_3
    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemStateReader;->Companion:Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemStateReader$Companion;

    invoke-virtual {v2, p1, v1}, Lcom/chimeragaming/pixelnavigator/games/buufury/BuuFuryMapItemStateReader$Companion;->unclaimed$app_debug(Ljava/util/List;[B)Ljava/util/List;

    move-result-object v2

    return-object v2

    .line 9
    .end local v0    # "highestFlag":I
    .end local v1    # "flags":[B
    :cond_4
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method
