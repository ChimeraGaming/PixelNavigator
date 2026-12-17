.class public final Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupPolicy;
.super Ljava/lang/Object;
.source "RetroArchSetupPolicy.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupPolicy$Failure;
    }
.end annotation


# static fields
.field private static final DATE_SUFFIX:Ljava/util/regex/Pattern;

.field private static final EARLIEST_BUILD_TIMESTAMP:J = 0x5e0be100L

.field public static final FAILURE_LIMIT:I = 0x3

.field public static final MIN_BUILD_TIMESTAMP:J = 0x6a1ccb80L

.field private static final VERSION:Ljava/util/regex/Pattern;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 15
    const-string v0, "\\(([0-9]{4}-[0-9]{2}-[0-9]{2})\\)\\s*$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupPolicy;->DATE_SUFFIX:Ljava/util/regex/Pattern;

    .line 16
    const-string v0, "(?:^|[^0-9])([0-9]+)\\.([0-9]+)(?:\\.([0-9]+))?"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupPolicy;->VERSION:Ljava/util/regex/Pattern;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static buildDate(J)Ljava/lang/String;
    .locals 0

    .line 51
    invoke-static {p0, p1}, Ljava/time/Instant;->ofEpochSecond(J)Ljava/time/Instant;

    move-result-object p0

    sget-object p1, Ljava/time/ZoneOffset;->UTC:Ljava/time/ZoneOffset;

    invoke-virtual {p0, p1}, Ljava/time/Instant;->atOffset(Ljava/time/ZoneOffset;)Ljava/time/OffsetDateTime;

    move-result-object p0

    invoke-virtual {p0}, Ljava/time/OffsetDateTime;->toLocalDate()Ljava/time/LocalDate;

    move-result-object p0

    invoke-virtual {p0}, Ljava/time/LocalDate;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static buildTimestamp(Ljava/lang/String;JJ)J
    .locals 7

    .line 37
    const-wide/32 v0, 0x5e0be100

    cmp-long v2, p1, v0

    const-wide/32 v3, 0x15180

    if-ltz v2, :cond_0

    add-long v5, p3, v3

    cmp-long v2, p1, v5

    if-gtz v2, :cond_0

    return-wide p1

    .line 38
    :cond_0
    if-eqz p0, :cond_2

    .line 39
    sget-object p1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupPolicy;->DATE_SUFFIX:Ljava/util/regex/Pattern;

    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 40
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 42
    const/4 p1, 0x1

    :try_start_0
    invoke-virtual {p0, p1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/time/LocalDate;->parse(Ljava/lang/CharSequence;)Ljava/time/LocalDate;

    move-result-object p0

    invoke-virtual {p0}, Ljava/time/LocalDate;->atStartOfDay()Ljava/time/LocalDateTime;

    move-result-object p0

    sget-object p1, Ljava/time/ZoneOffset;->UTC:Ljava/time/ZoneOffset;

    invoke-virtual {p0, p1}, Ljava/time/LocalDateTime;->toEpochSecond(Ljava/time/ZoneOffset;)J

    move-result-wide p0
    :try_end_0
    .catch Ljava/time/DateTimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 43
    cmp-long p2, p0, v0

    if-ltz p2, :cond_1

    add-long/2addr p3, v3

    cmp-long p2, p0, p3

    if-gtz p2, :cond_1

    return-wide p0

    .line 44
    :catch_0
    move-exception p0

    :cond_1
    nop

    .line 47
    :cond_2
    const-wide/16 p0, 0x0

    return-wide p0
.end method

.method public static eligibleBuild(Ljava/lang/String;J)Z
    .locals 2

    .line 55
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupPolicy;->version(Ljava/lang/String;)[I

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupPolicy;->supportedVersion(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    :cond_0
    const-wide/16 v0, 0x0

    cmp-long p0, p1, v0

    if-eqz p0, :cond_2

    const-wide/32 v0, 0x6a1ccb80

    cmp-long p0, p1, v0

    if-ltz p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public static fail(IILjava/lang/String;Ljava/lang/String;Z)Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupPolicy$Failure;
    .locals 8

    .line 74
    if-nez p4, :cond_3

    if-eqz p3, :cond_3

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    .line 76
    :cond_0
    const/4 v0, 0x1

    add-int/lit8 v1, p0, 0x1

    .line 77
    sub-int v2, v1, p1

    const/4 v4, 0x3

    if-lt v2, v4, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    move v4, v0

    .line 78
    new-instance v6, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupPolicy$Failure;

    if-eqz v4, :cond_2

    move v2, v1

    goto :goto_1

    :cond_2
    move v2, p1

    :goto_1
    const/4 v5, 0x0

    move-object v0, v6

    move-object v3, p3

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupPolicy$Failure;-><init>(IILjava/lang/String;ZLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupPolicy$1;)V

    return-object v6

    .line 75
    :cond_3
    :goto_2
    new-instance v6, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupPolicy$Failure;

    const/4 v5, 0x0

    const/4 v7, 0x0

    move-object v0, v6

    move v1, p0

    move v2, p1

    move-object v3, p2

    move v4, v5

    move-object v5, v7

    invoke-direct/range {v0 .. v5}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupPolicy$Failure;-><init>(IILjava/lang/String;ZLcom/chimeragaming/pixelnavigator/ui/RetroArchSetupPolicy$1;)V

    return-object v6
.end method

.method public static sameVersion(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 4

    .line 60
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupPolicy;->version(Ljava/lang/String;)[I

    move-result-object p0

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupPolicy;->version(Ljava/lang/String;)[I

    move-result-object p1

    .line 61
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p0, :cond_2

    if-nez p1, :cond_0

    goto :goto_1

    .line 62
    :cond_0
    aget v2, p0, v1

    aget v3, p1, v1

    if-ne v2, v3, :cond_1

    aget v2, p0, v0

    aget v3, p1, v0

    if-ne v2, v3, :cond_1

    const/4 v2, 0x2

    aget p0, p0, v2

    aget p1, p1, v2

    if-ne p0, p1, :cond_1

    goto :goto_0

    :cond_1
    move v0, v1

    :goto_0
    return v0

    .line 61
    :cond_2
    :goto_1
    if-nez p0, :cond_3

    if-eqz p1, :cond_3

    goto :goto_2

    :cond_3
    move v0, v1

    :goto_2
    return v0
.end method

.method public static supportedVersion(Ljava/lang/String;)Z
    .locals 6

    .line 27
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupPolicy;->version(Ljava/lang/String;)[I

    move-result-object p0

    .line 28
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 29
    :cond_0
    const/16 v1, 0x16

    const/4 v2, 0x2

    const/4 v3, 0x1

    filled-new-array {v3, v1, v2}, [I

    move-result-object v1

    .line 30
    move v2, v0

    :goto_0
    const/4 v4, 0x3

    if-ge v2, v4, :cond_3

    .line 31
    aget v4, p0, v2

    aget v5, v1, v2

    if-eq v4, v5, :cond_2

    aget p0, p0, v2

    aget v1, v1, v2

    if-le p0, v1, :cond_1

    move v0, v3

    :cond_1
    return v0

    .line 30
    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 33
    :cond_3
    return v3
.end method

.method public static version(Ljava/lang/String;)[I
    .locals 5

    .line 19
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 20
    :cond_0
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/RetroArchSetupPolicy;->VERSION:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 21
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-nez v1, :cond_1

    return-object v0

    .line 22
    :cond_1
    const/4 v1, 0x1

    :try_start_0
    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x2

    invoke-virtual {p0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 23
    const/4 v3, 0x3

    invoke-virtual {p0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_2

    const/4 p0, 0x0

    goto :goto_0

    :cond_2
    invoke-virtual {p0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    :goto_0
    filled-new-array {v1, v2, p0}, [I

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 22
    return-object p0

    .line 24
    :catch_0
    move-exception p0

    return-object v0
.end method
