.class final Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;
.super Ljava/lang/Object;
.source "DebugLogSession.java"


# static fields
.field private static final ACTION_LIMIT:I = 0x2710

.field private static final FILE_TIME:Ljava/time/format/DateTimeFormatter;

.field private static final TECHNICAL_LIMIT:I = 0xbb80

.field private static final TRUNCATED:Ljava/lang/String; = "[Earlier entries omitted. Showing the latest events.]\n"


# instance fields
.field final actions:Ljava/lang/String;

.field final device:Ljava/lang/String;

.field final live:Z

.field final started:J

.field final technical:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 12
    const-string v0, "uuuu-MM-dd_HHmmss_SSS\'Z\'"

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {v0, v1}, Ljava/time/format/DateTimeFormatter;->ofPattern(Ljava/lang/String;Ljava/util/Locale;)Ljava/time/format/DateTimeFormatter;

    move-result-object v0

    sget-object v1, Ljava/time/ZoneOffset;->UTC:Ljava/time/ZoneOffset;

    .line 13
    invoke-virtual {v0, v1}, Ljava/time/format/DateTimeFormatter;->withZone(Ljava/time/ZoneId;)Ljava/time/format/DateTimeFormatter;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;->FILE_TIME:Ljava/time/format/DateTimeFormatter;

    .line 12
    return-void
.end method

.method constructor <init>(JZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput-wide p1, p0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;->started:J

    .line 23
    iput-boolean p3, p0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;->live:Z

    .line 24
    iput-object p4, p0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;->device:Ljava/lang/String;

    .line 25
    iput-object p5, p0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;->actions:Ljava/lang/String;

    .line 26
    iput-object p6, p0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;->technical:Ljava/lang/String;

    .line 27
    return-void
.end method

.method private static append(Ljava/lang/String;JLjava/lang/String;I)Ljava/lang/String;
    .locals 1

    .line 62
    if-nez p3, :cond_0

    return-object p0

    .line 63
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-static {p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;->line(JLjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 64
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    if-gt p1, p4, :cond_1

    return-object p0

    .line 65
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    sub-int/2addr p1, p4

    const-string p2, "[Earlier entries omitted. Showing the latest events.]\n"

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p3

    add-int/2addr p1, p3

    add-int/lit8 p1, p1, -0x1

    const/16 p3, 0xa

    invoke-virtual {p0, p3, p1}, Ljava/lang/String;->indexOf(II)I

    move-result p1

    .line 66
    :goto_0
    add-int/lit8 p1, p1, 0x1

    const-string p4, "    "

    invoke-virtual {p0, p4, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;I)Z

    move-result p4

    if-eqz p4, :cond_2

    invoke-virtual {p0, p3, p1}, Ljava/lang/String;->indexOf(II)I

    move-result p1

    goto :goto_0

    .line 67
    :cond_2
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static entries(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 58
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "No events recorded.\n"

    :cond_0
    return-object p0
.end method

.method private static line(JLjava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 71
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0, p1}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "  "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static start(JLjava/lang/String;)Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;
    .locals 8

    .line 30
    new-instance v7, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;

    const-string v0, "Started debug logging"

    invoke-static {p0, p1, v0}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;->line(JLjava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, ""

    const/4 v3, 0x1

    move-object v0, v7

    move-wide v1, p0

    move-object v4, p2

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;-><init>(JZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v7
.end method


# virtual methods
.method end(J)Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;
    .locals 7

    .line 41
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;->live:Z

    if-nez v0, :cond_0

    return-object p0

    .line 42
    :cond_0
    const-string v0, "Ended debug logging"

    const-string v1, "Debug logging ended"

    invoke-virtual {p0, p1, p2, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;->record(JLjava/lang/String;Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;

    move-result-object p1

    .line 43
    new-instance p2, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;

    iget-wide v1, p0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;->started:J

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;->device:Ljava/lang/String;

    iget-object v5, p1, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;->actions:Ljava/lang/String;

    iget-object v6, p1, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;->technical:Ljava/lang/String;

    const/4 v3, 0x0

    move-object v0, p2

    invoke-direct/range {v0 .. v6}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;-><init>(JZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object p2
.end method

.method fileName()Ljava/lang/String;
    .locals 4

    .line 54
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "PixelNavigator-debug-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;->FILE_TIME:Ljava/time/format/DateTimeFormatter;

    iget-wide v2, p0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;->started:J

    invoke-static {v2, v3}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/time/format/DateTimeFormatter;->format(Ljava/time/temporal/TemporalAccessor;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ".txt"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method record(JLjava/lang/String;Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;
    .locals 8

    .line 34
    iget-boolean v0, p0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;->live:Z

    if-nez v0, :cond_0

    return-object p0

    .line 35
    :cond_0
    new-instance v0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;

    iget-wide v2, p0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;->started:J

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;->device:Ljava/lang/String;

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;->actions:Ljava/lang/String;

    .line 36
    const/16 v4, 0x2710

    invoke-static {v1, p1, p2, p3, v4}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;->append(Ljava/lang/String;JLjava/lang/String;I)Ljava/lang/String;

    move-result-object v6

    iget-object p3, p0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;->technical:Ljava/lang/String;

    .line 37
    const v1, 0xbb80

    invoke-static {p3, p1, p2, p4, v1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;->append(Ljava/lang/String;JLjava/lang/String;I)Ljava/lang/String;

    move-result-object v7

    const/4 v4, 0x1

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;-><init>(JZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 35
    return-object v0
.end method

.method text()Ljava/lang/String;
    .locals 3

    .line 47
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Starting Debug Log\nStarted "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;->started:J

    invoke-static {v1, v2}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n\nDevice Info\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;->device:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\n\nPlayer Actions\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;->actions:Ljava/lang/String;

    .line 49
    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;->entries(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "\nTechnical Info Dump\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;->technical:Ljava/lang/String;

    .line 50
    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/DebugLogSession;->entries(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 47
    return-object v0
.end method
