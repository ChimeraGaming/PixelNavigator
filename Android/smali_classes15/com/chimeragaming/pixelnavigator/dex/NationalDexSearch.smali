.class public final Lcom/chimeragaming/pixelnavigator/dex/NationalDexSearch;
.super Ljava/lang/Object;
.source "NationalDexCatalog.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nNationalDexCatalog.kt\nKotlin\n*S Kotlin\n*F\n+ 1 NationalDexCatalog.kt\ncom/chimeragaming/pixelnavigator/dex/NationalDexSearch\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 _Sequences.kt\nkotlin/sequences/SequencesKt___SequencesKt\n*L\n1#1,455:1\n1053#2:456\n607#3:457\n*S KotlinDebug\n*F\n+ 1 NationalDexCatalog.kt\ncom/chimeragaming/pixelnavigator/dex/NationalDexSearch\n*L\n65#1:456\n72#1:457\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\"\u0010\u0004\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u00052\u000c\u0010\u0007\u001a\u0008\u0012\u0004\u0012\u00020\u00060\u00052\u0006\u0010\u0008\u001a\u00020\t\u00a8\u0006\n"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/dex/NationalDexSearch;",
        "",
        "<init>",
        "()V",
        "filter",
        "",
        "Lcom/chimeragaming/pixelnavigator/dex/NationalDexEntry;",
        "entries",
        "rawQuery",
        "",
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
.field public static final INSTANCE:Lcom/chimeragaming/pixelnavigator/dex/NationalDexSearch;


# direct methods
.method public static synthetic $r8$lambda$509vKVqaKcGo6jNBnpujIg6bvn0(Ljava/lang/Integer;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/dex/NationalDexEntry;)Z
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexSearch;->filter$lambda$0(Ljava/lang/Integer;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/dex/NationalDexEntry;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexSearch;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexSearch;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/dex/NationalDexSearch;->INSTANCE:Lcom/chimeragaming/pixelnavigator/dex/NationalDexSearch;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final filter$lambda$0(Ljava/lang/Integer;Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/dex/NationalDexEntry;)Z
    .locals 4
    .param p0, "$number"    # Ljava/lang/Integer;
    .param p1, "$query"    # Ljava/lang/String;
    .param p2, "entry"    # Lcom/chimeragaming/pixelnavigator/dex/NationalDexEntry;

    const-string v0, "entry"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 69
    if-eqz p0, :cond_0

    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexEntry;->getNumber()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {v0, p1, v3, v1, v2}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    goto :goto_0

    .line 70
    :cond_0
    invoke-virtual {p2}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexEntry;->getName()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    move-object v1, p1

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lkotlin/text/StringsKt;->contains(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    :goto_0
    return v0
.end method


# virtual methods
.method public final filter(Ljava/util/List;Ljava/lang/String;)Ljava/util/List;
    .locals 5
    .param p1, "entries"    # Ljava/util/List;
    .param p2, "rawQuery"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/dex/NationalDexEntry;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/dex/NationalDexEntry;",
            ">;"
        }
    .end annotation

    const-string v0, "entries"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "rawQuery"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 64
    move-object v0, p2

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "#"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 65
    .local v0, "query":Ljava/lang/String;
    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_1

    move-object v1, p1

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$sortedBy$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 456
    .local v2, "$i$f$sortedBy":I
    new-instance v3, Lcom/chimeragaming/pixelnavigator/dex/NationalDexSearch$filter$$inlined$sortedBy$1;

    invoke-direct {v3}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexSearch$filter$$inlined$sortedBy$1;-><init>()V

    check-cast v3, Ljava/util/Comparator;

    invoke-static {v1, v3}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v1

    .line 65
    .end local v1    # "$this$sortedBy$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$sortedBy":I
    return-object v1

    .line 66
    :cond_1
    invoke-static {v0}, Lkotlin/text/StringsKt;->toIntOrNull(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    .line 67
    .local v1, "number":Ljava/lang/Integer;
    move-object v2, p1

    check-cast v2, Ljava/lang/Iterable;

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->asSequence(Ljava/lang/Iterable;)Lkotlin/sequences/Sequence;

    move-result-object v2

    .line 68
    new-instance v3, Lcom/chimeragaming/pixelnavigator/dex/NationalDexSearch$$ExternalSyntheticLambda0;

    invoke-direct {v3, v1, v0}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexSearch$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Integer;Ljava/lang/String;)V

    invoke-static {v2, v3}, Lkotlin/sequences/SequencesKt;->filter(Lkotlin/sequences/Sequence;Lkotlin/jvm/functions/Function1;)Lkotlin/sequences/Sequence;

    move-result-object v2

    .line 72
    nop

    .local v2, "$this$sortedBy$iv":Lkotlin/sequences/Sequence;
    const/4 v3, 0x0

    .line 457
    .local v3, "$i$f$sortedBy":I
    new-instance v4, Lcom/chimeragaming/pixelnavigator/dex/NationalDexSearch$filter$$inlined$sortedBy$2;

    invoke-direct {v4}, Lcom/chimeragaming/pixelnavigator/dex/NationalDexSearch$filter$$inlined$sortedBy$2;-><init>()V

    check-cast v4, Ljava/util/Comparator;

    invoke-static {v2, v4}, Lkotlin/sequences/SequencesKt;->sortedWith(Lkotlin/sequences/Sequence;Ljava/util/Comparator;)Lkotlin/sequences/Sequence;

    move-result-object v2

    .line 73
    .end local v2    # "$this$sortedBy$iv":Lkotlin/sequences/Sequence;
    .end local v3    # "$i$f$sortedBy":I
    invoke-static {v2}, Lkotlin/sequences/SequencesKt;->toList(Lkotlin/sequences/Sequence;)Ljava/util/List;

    move-result-object v2

    .line 67
    return-object v2
.end method
