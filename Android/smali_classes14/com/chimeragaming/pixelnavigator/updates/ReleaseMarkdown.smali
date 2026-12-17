.class public final Lcom/chimeragaming/pixelnavigator/updates/ReleaseMarkdown;
.super Ljava/lang/Object;
.source "ReleaseMarkdown.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nReleaseMarkdown.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ReleaseMarkdown.kt\ncom/chimeragaming/pixelnavigator/updates/ReleaseMarkdown\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 _Sequences.kt\nkotlin/sequences/SequencesKt___SequencesKt\n*L\n1#1,82:1\n1872#2,3:83\n1317#3,2:86\n*S KotlinDebug\n*F\n+ 1 ReleaseMarkdown.kt\ncom/chimeragaming/pixelnavigator/updates/ReleaseMarkdown\n*L\n21#1:83,3\n54#1:86,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0016\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u000cJ\u0018\u0010\r\u001a\u00020\u000e2\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\nH\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0012"
    }
    d2 = {
        "Lcom/chimeragaming/pixelnavigator/updates/ReleaseMarkdown;",
        "",
        "<init>",
        "()V",
        "inlineToken",
        "Lkotlin/text/Regex;",
        "linkToken",
        "render",
        "Landroid/text/Spanned;",
        "markdown",
        "",
        "accentColor",
        "",
        "appendInline",
        "",
        "output",
        "Landroid/text/SpannableStringBuilder;",
        "text",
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
.field public static final INSTANCE:Lcom/chimeragaming/pixelnavigator/updates/ReleaseMarkdown;

.field private static final inlineToken:Lkotlin/text/Regex;

.field private static final linkToken:Lkotlin/text/Regex;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/chimeragaming/pixelnavigator/updates/ReleaseMarkdown;

    invoke-direct {v0}, Lcom/chimeragaming/pixelnavigator/updates/ReleaseMarkdown;-><init>()V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/updates/ReleaseMarkdown;->INSTANCE:Lcom/chimeragaming/pixelnavigator/updates/ReleaseMarkdown;

    .line 16
    new-instance v0, Lkotlin/text/Regex;

    const-string v1, "(`[^`]+`|\\*\\*[^*]+\\*\\*|__[^_]+__|\\*[^*]+\\*|_[^_]+_|\\[[^]]+]\\([^)]+\\))"

    invoke-direct {v0, v1}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/updates/ReleaseMarkdown;->inlineToken:Lkotlin/text/Regex;

    .line 17
    new-instance v0, Lkotlin/text/Regex;

    const-string v1, "^\\[([^]]+)]\\(([^)]+)\\)$"

    invoke-direct {v0, v1}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/chimeragaming/pixelnavigator/updates/ReleaseMarkdown;->linkToken:Lkotlin/text/Regex;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final appendInline(Landroid/text/SpannableStringBuilder;Ljava/lang/String;)V
    .locals 18
    .param p1, "output"    # Landroid/text/SpannableStringBuilder;
    .param p2, "text"    # Ljava/lang/String;

    .line 53
    move-object/from16 v0, p1

    move-object/from16 v1, p2

    const/4 v2, 0x0

    .line 54
    .local v2, "cursor":I
    sget-object v3, Lcom/chimeragaming/pixelnavigator/updates/ReleaseMarkdown;->inlineToken:Lkotlin/text/Regex;

    move-object v4, v1

    check-cast v4, Ljava/lang/CharSequence;

    const/4 v5, 0x0

    const/4 v6, 0x2

    const/4 v7, 0x0

    invoke-static {v3, v4, v5, v6, v7}, Lkotlin/text/Regex;->findAll$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/sequences/Sequence;

    move-result-object v3

    .local v3, "$this$forEach$iv":Lkotlin/sequences/Sequence;
    const/4 v4, 0x0

    .line 86
    .local v4, "$i$f$forEach":I
    invoke-interface {v3}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    const-string v10, "substring(...)"

    if-eqz v9, :cond_4

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .local v9, "element$iv":Ljava/lang/Object;
    move-object v11, v9

    check-cast v11, Lkotlin/text/MatchResult;

    .local v11, "match":Lkotlin/text/MatchResult;
    const/4 v12, 0x0

    .line 55
    .local v12, "$i$a$-forEach-ReleaseMarkdown$appendInline$1":I
    invoke-interface {v11}, Lkotlin/text/MatchResult;->getRange()Lkotlin/ranges/IntRange;

    move-result-object v13

    invoke-virtual {v13}, Lkotlin/ranges/IntRange;->getFirst()I

    move-result v13

    invoke-virtual {v1, v2, v13}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v13

    invoke-static {v13, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v13, Ljava/lang/CharSequence;

    invoke-virtual {v0, v13}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 56
    invoke-interface {v11}, Lkotlin/text/MatchResult;->getValue()Ljava/lang/String;

    move-result-object v13

    .line 57
    .local v13, "token":Ljava/lang/String;
    invoke-virtual/range {p1 .. p1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v14

    .line 58
    .local v14, "start":I
    sget-object v15, Lcom/chimeragaming/pixelnavigator/updates/ReleaseMarkdown;->linkToken:Lkotlin/text/Regex;

    move-object v5, v13

    check-cast v5, Ljava/lang/CharSequence;

    invoke-virtual {v15, v5}, Lkotlin/text/Regex;->matchEntire(Ljava/lang/CharSequence;)Lkotlin/text/MatchResult;

    move-result-object v5

    .line 59
    .local v5, "link":Lkotlin/text/MatchResult;
    nop

    .line 60
    const/16 v15, 0x21

    const/4 v7, 0x1

    if-eqz v5, :cond_0

    .line 61
    invoke-interface {v5}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v10

    invoke-interface {v10, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/CharSequence;

    invoke-virtual {v0, v10}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 62
    new-instance v10, Landroid/text/style/URLSpan;

    invoke-interface {v5}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v7

    invoke-interface {v7, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-direct {v10, v7}, Landroid/text/style/URLSpan;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v7

    invoke-virtual {v0, v10, v14, v7, v15}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    move-object/from16 v16, v3

    move/from16 v17, v4

    const/4 v7, 0x1

    const/4 v15, 0x0

    goto/16 :goto_2

    .line 64
    :cond_0
    const-string v7, "**"

    move-object/from16 v16, v3

    const/4 v3, 0x0

    const/4 v15, 0x0

    .end local v3    # "$this$forEach$iv":Lkotlin/sequences/Sequence;
    .local v16, "$this$forEach$iv":Lkotlin/sequences/Sequence;
    invoke-static {v13, v7, v15, v6, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_3

    const-string v7, "__"

    invoke-static {v13, v7, v15, v6, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    move/from16 v17, v4

    goto :goto_1

    .line 68
    :cond_1
    move-object v7, v13

    check-cast v7, Ljava/lang/CharSequence;

    move/from16 v17, v4

    .end local v4    # "$i$f$forEach":I
    .local v17, "$i$f$forEach":I
    const/16 v4, 0x60

    invoke-static {v7, v4, v15, v6, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/CharSequence;CZILjava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 69
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v7, 0x1

    sub-int/2addr v4, v7

    invoke-virtual {v13, v7, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v0, v4}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 70
    new-instance v4, Landroid/text/style/TypefaceSpan;

    const-string v7, "monospace"

    invoke-direct {v4, v7}, Landroid/text/style/TypefaceSpan;-><init>(Ljava/lang/String;)V

    invoke-virtual/range {p1 .. p1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v7

    const/16 v10, 0x21

    invoke-virtual {v0, v4, v14, v7, v10}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    const/4 v7, 0x1

    goto :goto_2

    .line 73
    :cond_2
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v7, 0x1

    sub-int/2addr v4, v7

    invoke-virtual {v13, v7, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v0, v4}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 74
    new-instance v4, Landroid/text/style/StyleSpan;

    invoke-direct {v4, v6}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-virtual/range {p1 .. p1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v7

    const/16 v10, 0x21

    invoke-virtual {v0, v4, v14, v7, v10}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    const/4 v7, 0x1

    goto :goto_2

    .line 64
    .end local v17    # "$i$f$forEach":I
    .restart local v4    # "$i$f$forEach":I
    :cond_3
    move/from16 v17, v4

    .line 65
    .end local v4    # "$i$f$forEach":I
    .restart local v17    # "$i$f$forEach":I
    :goto_1
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v4, v6

    invoke-virtual {v13, v6, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v0, v4}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 66
    new-instance v4, Landroid/text/style/StyleSpan;

    const/4 v7, 0x1

    invoke-direct {v4, v7}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-virtual/range {p1 .. p1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v10

    const/16 v3, 0x21

    invoke-virtual {v0, v4, v14, v10, v3}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 77
    :goto_2
    invoke-interface {v11}, Lkotlin/text/MatchResult;->getRange()Lkotlin/ranges/IntRange;

    move-result-object v3

    invoke-virtual {v3}, Lkotlin/ranges/IntRange;->getLast()I

    move-result v3

    add-int/lit8 v2, v3, 0x1

    .line 78
    nop

    .line 86
    .end local v5    # "link":Lkotlin/text/MatchResult;
    .end local v11    # "match":Lkotlin/text/MatchResult;
    .end local v12    # "$i$a$-forEach-ReleaseMarkdown$appendInline$1":I
    .end local v13    # "token":Ljava/lang/String;
    .end local v14    # "start":I
    move v5, v15

    move-object/from16 v3, v16

    move/from16 v4, v17

    const/4 v7, 0x0

    .end local v9    # "element$iv":Ljava/lang/Object;
    goto/16 :goto_0

    .line 87
    .end local v16    # "$this$forEach$iv":Lkotlin/sequences/Sequence;
    .end local v17    # "$i$f$forEach":I
    .restart local v3    # "$this$forEach$iv":Lkotlin/sequences/Sequence;
    .restart local v4    # "$i$f$forEach":I
    :cond_4
    move-object/from16 v16, v3

    .line 79
    .end local v3    # "$this$forEach$iv":Lkotlin/sequences/Sequence;
    .end local v4    # "$i$f$forEach":I
    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v10}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v0, v3}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 80
    return-void
.end method


# virtual methods
.method public final render(Ljava/lang/String;I)Landroid/text/Spanned;
    .locals 21
    .param p1, "markdown"    # Ljava/lang/String;
    .param p2, "accentColor"    # I

    move-object/from16 v6, p1

    move/from16 v7, p2

    const-string v0, "markdown"

    invoke-static {v6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 20
    new-instance v0, Landroid/text/SpannableStringBuilder;

    invoke-direct {v0}, Landroid/text/SpannableStringBuilder;-><init>()V

    move-object v8, v0

    .line 21
    .local v8, "output":Landroid/text/SpannableStringBuilder;
    const/4 v4, 0x4

    const/4 v5, 0x0

    const-string v1, "\r\n"

    const-string v2, "\n"

    const/4 v3, 0x0

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v5}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->lines(Ljava/lang/CharSequence;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 83
    .local v1, "$i$f$forEachIndexed":I
    const/4 v2, 0x0

    .line 84
    .local v2, "index$iv":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .local v4, "item$iv":Ljava/lang/Object;
    add-int/lit8 v5, v2, 0x1

    .end local v2    # "index$iv":I
    .local v5, "index$iv":I
    if-gez v2, :cond_0

    invoke-static {}, Lkotlin/collections/CollectionsKt;->throwIndexOverflow()V

    :cond_0
    move-object v9, v4

    check-cast v9, Ljava/lang/String;

    .local v2, "index":I
    .local v9, "rawLine":Ljava/lang/String;
    const/4 v10, 0x0

    .line 22
    .local v10, "$i$a$-forEachIndexed-ReleaseMarkdown$render$1":I
    move-object v11, v9

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v11}, Lkotlin/text/StringsKt;->trimEnd(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v11

    .line 23
    .local v11, "line":Ljava/lang/String;
    new-instance v12, Lkotlin/text/Regex;

    const-string v13, "^(#{1,3})\\s+(.+)$"

    invoke-direct {v12, v13}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    move-object v13, v11

    check-cast v13, Ljava/lang/CharSequence;

    invoke-virtual {v12, v13}, Lkotlin/text/Regex;->matchEntire(Ljava/lang/CharSequence;)Lkotlin/text/MatchResult;

    move-result-object v12

    .line 24
    .local v12, "heading":Lkotlin/text/MatchResult;
    new-instance v13, Lkotlin/text/Regex;

    const-string v14, "^\\s*[-*+]\\s+(.+)$"

    invoke-direct {v13, v14}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    move-object v14, v11

    check-cast v14, Ljava/lang/CharSequence;

    invoke-virtual {v13, v14}, Lkotlin/text/Regex;->matchEntire(Ljava/lang/CharSequence;)Lkotlin/text/MatchResult;

    move-result-object v13

    .line 25
    .local v13, "bullet":Lkotlin/text/MatchResult;
    new-instance v14, Lkotlin/text/Regex;

    const-string v15, "^\\s*\\d+[.)]\\s+(.+)$"

    invoke-direct {v14, v15}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    move-object v15, v11

    check-cast v15, Ljava/lang/CharSequence;

    invoke-virtual {v14, v15}, Lkotlin/text/Regex;->matchEntire(Ljava/lang/CharSequence;)Lkotlin/text/MatchResult;

    move-result-object v14

    .line 26
    .local v14, "numbered":Lkotlin/text/MatchResult;
    invoke-virtual {v8}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v15

    .line 27
    .local v15, "start":I
    nop

    .line 28
    move-object/from16 v16, v0

    .end local v0    # "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    .local v16, "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    if-eqz v12, :cond_1

    .line 29
    sget-object v0, Lcom/chimeragaming/pixelnavigator/updates/ReleaseMarkdown;->INSTANCE:Lcom/chimeragaming/pixelnavigator/updates/ReleaseMarkdown;

    move/from16 v19, v1

    .end local v1    # "$i$f$forEachIndexed":I
    .local v19, "$i$f$forEachIndexed":I
    invoke-interface {v12}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v1

    move-object/from16 v20, v3

    const/4 v3, 0x2

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-direct {v0, v8, v1}, Lcom/chimeragaming/pixelnavigator/updates/ReleaseMarkdown;->appendInline(Landroid/text/SpannableStringBuilder;Ljava/lang/String;)V

    .line 30
    new-instance v0, Landroid/text/style/StyleSpan;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-virtual {v8}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v3

    const/16 v1, 0x21

    invoke-virtual {v8, v0, v15, v3, v1}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 31
    new-instance v0, Landroid/text/style/ForegroundColorSpan;

    invoke-direct {v0, v7}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v8}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v3

    invoke-virtual {v8, v0, v15, v3, v1}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 32
    invoke-interface {v12}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    const v0, 0x3f8a3d71    # 1.08f

    goto :goto_1

    :pswitch_0
    const v0, 0x3f99999a    # 1.2f

    goto :goto_1

    :pswitch_1
    const v0, 0x3faccccd    # 1.35f

    .line 33
    .local v0, "scale":F
    :goto_1
    new-instance v1, Landroid/text/style/RelativeSizeSpan;

    invoke-direct {v1, v0}, Landroid/text/style/RelativeSizeSpan;-><init>(F)V

    invoke-virtual {v8}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v3

    move/from16 v17, v0

    const/16 v0, 0x21

    .end local v0    # "scale":F
    .local v17, "scale":F
    invoke-virtual {v8, v1, v15, v3, v0}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    move-object/from16 v18, v4

    .end local v17    # "scale":F
    goto/16 :goto_2

    .line 35
    .end local v19    # "$i$f$forEachIndexed":I
    .restart local v1    # "$i$f$forEachIndexed":I
    :cond_1
    move/from16 v19, v1

    move-object/from16 v20, v3

    .end local v1    # "$i$f$forEachIndexed":I
    .restart local v19    # "$i$f$forEachIndexed":I
    if-eqz v13, :cond_2

    .line 36
    sget-object v0, Lcom/chimeragaming/pixelnavigator/updates/ReleaseMarkdown;->INSTANCE:Lcom/chimeragaming/pixelnavigator/updates/ReleaseMarkdown;

    invoke-interface {v13}, Lkotlin/text/MatchResult;->getGroupValues()Ljava/util/List;

    move-result-object v1

    const/4 v3, 0x1

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-direct {v0, v8, v1}, Lcom/chimeragaming/pixelnavigator/updates/ReleaseMarkdown;->appendInline(Landroid/text/SpannableStringBuilder;Ljava/lang/String;)V

    .line 37
    new-instance v0, Landroid/text/style/BulletSpan;

    const/16 v1, 0x12

    invoke-direct {v0, v1, v7}, Landroid/text/style/BulletSpan;-><init>(II)V

    invoke-virtual {v8}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v1

    const/16 v3, 0x21

    invoke-virtual {v8, v0, v15, v1, v3}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    move-object/from16 v18, v4

    goto :goto_2

    .line 39
    :cond_2
    if-eqz v14, :cond_3

    sget-object v0, Lcom/chimeragaming/pixelnavigator/updates/ReleaseMarkdown;->INSTANCE:Lcom/chimeragaming/pixelnavigator/updates/ReleaseMarkdown;

    move-object v1, v11

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trimStart(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v8, v1}, Lcom/chimeragaming/pixelnavigator/updates/ReleaseMarkdown;->appendInline(Landroid/text/SpannableStringBuilder;Ljava/lang/String;)V

    move-object/from16 v18, v4

    goto :goto_2

    .line 40
    :cond_3
    const/4 v0, 0x0

    const/4 v1, 0x0

    const-string v3, ">"

    move-object/from16 v18, v4

    const/4 v4, 0x2

    .end local v4    # "item$iv":Ljava/lang/Object;
    .local v18, "item$iv":Ljava/lang/Object;
    invoke-static {v11, v3, v0, v4, v1}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 41
    sget-object v0, Lcom/chimeragaming/pixelnavigator/updates/ReleaseMarkdown;->INSTANCE:Lcom/chimeragaming/pixelnavigator/updates/ReleaseMarkdown;

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v11, v3}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v1}, Lkotlin/text/StringsKt;->trimStart(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v8, v1}, Lcom/chimeragaming/pixelnavigator/updates/ReleaseMarkdown;->appendInline(Landroid/text/SpannableStringBuilder;Ljava/lang/String;)V

    .line 42
    new-instance v0, Landroid/text/style/ForegroundColorSpan;

    const v1, -0x333334

    invoke-direct {v0, v1}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v8}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v1

    const/16 v3, 0x21

    invoke-virtual {v8, v0, v15, v1, v3}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 43
    new-instance v0, Landroid/text/style/StyleSpan;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-virtual {v8}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v1

    invoke-virtual {v8, v0, v15, v1, v3}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    goto :goto_2

    .line 45
    :cond_4
    sget-object v0, Lcom/chimeragaming/pixelnavigator/updates/ReleaseMarkdown;->INSTANCE:Lcom/chimeragaming/pixelnavigator/updates/ReleaseMarkdown;

    invoke-direct {v0, v8, v11}, Lcom/chimeragaming/pixelnavigator/updates/ReleaseMarkdown;->appendInline(Landroid/text/SpannableStringBuilder;Ljava/lang/String;)V

    .line 47
    :goto_2
    move-object v0, v6

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->lines(Ljava/lang/CharSequence;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->getLastIndex(Ljava/util/List;)I

    move-result v0

    if-eq v2, v0, :cond_5

    const/16 v0, 0xa

    invoke-virtual {v8, v0}, Landroid/text/SpannableStringBuilder;->append(C)Landroid/text/SpannableStringBuilder;

    .line 48
    :cond_5
    nop

    .line 84
    .end local v2    # "index":I
    .end local v9    # "rawLine":Ljava/lang/String;
    .end local v10    # "$i$a$-forEachIndexed-ReleaseMarkdown$render$1":I
    .end local v11    # "line":Ljava/lang/String;
    .end local v12    # "heading":Lkotlin/text/MatchResult;
    .end local v13    # "bullet":Lkotlin/text/MatchResult;
    .end local v14    # "numbered":Lkotlin/text/MatchResult;
    .end local v15    # "start":I
    move v2, v5

    move-object/from16 v0, v16

    move/from16 v1, v19

    move-object/from16 v3, v20

    .end local v18    # "item$iv":Ljava/lang/Object;
    goto/16 :goto_0

    .line 85
    .end local v5    # "index$iv":I
    .end local v16    # "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    .end local v19    # "$i$f$forEachIndexed":I
    .local v0, "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    .restart local v1    # "$i$f$forEachIndexed":I
    .local v2, "index$iv":I
    :cond_6
    move-object/from16 v16, v0

    .line 49
    .end local v0    # "$this$forEachIndexed$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$forEachIndexed":I
    .end local v2    # "index$iv":I
    move-object v0, v8

    check-cast v0, Landroid/text/Spanned;

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
