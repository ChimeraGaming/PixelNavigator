.class public final Lcom/chimeragaming/pixelnavigator/ui/RomLookupPolicy;
.super Ljava/lang/Object;
.source "RomLookupPolicy.java"


# static fields
.field private static final COMBINED:Ljava/util/regex/Pattern;

.field private static final DAWN_OF_SOULS:I = 0x66

.field private static final DRAGON_COMBINED:Ljava/util/regex/Pattern;

.field private static final DRAGON_TITLE:Ljava/util/regex/Pattern;

.field private static final PROFILE:Ljava/util/regex/Pattern;

.field private static final TITLE:Ljava/util/regex/Pattern;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 11
    const-string v0, "^final_fantasy_([ivx]+|[0-9]+)_advance$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/RomLookupPolicy;->PROFILE:Ljava/util/regex/Pattern;

    .line 12
    const-string v0, "(?:^|\\s)(?:final\\s*fantasy|ff)\\s*(?:i\\s+(?:and\\s+)?ii|1\\s+(?:and\\s+)?2)(?=\\s|dawn|$)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/RomLookupPolicy;->COMBINED:Ljava/util/regex/Pattern;

    .line 13
    const-string v0, "(?:^|\\s)(?:final\\s*fantasy|ff)\\s*([ivx]+|[0-9]+)(?=\\s|advance|$)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/RomLookupPolicy;->TITLE:Ljava/util/regex/Pattern;

    .line 14
    const-string v0, "(?:^|\\s)(?:dragon\\s*(?:warrior|quest)|(?:dw|dq))\\s*(?:i\\s+(?:and\\s+)?ii|1\\s+(?:and\\s+)?2)(?=\\s|$)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/RomLookupPolicy;->DRAGON_COMBINED:Ljava/util/regex/Pattern;

    .line 15
    const-string v0, "(?:^|\\s)(?:dragon\\s*(?:warrior|quest)|dw|dq)\\s*([ivx]+|[0-9]+)(?=\\s|$)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/RomLookupPolicy;->DRAGON_TITLE:Ljava/util/regex/Pattern;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static allowsFolderMatch(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 5

    .line 27
    const-string v0, "dragon_warrior_i_ii"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "dragon_warrior_iii"

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez v1, :cond_3

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 34
    :cond_0
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/RomLookupPolicy;->profileSerial(Ljava/lang/String;)I

    move-result p1

    .line 35
    if-ltz p1, :cond_2

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RomLookupPolicy;->fileSerial(Ljava/lang/String;)I

    move-result p0

    if-ne p1, p0, :cond_1

    goto :goto_0

    :cond_1
    move v3, v4

    :cond_2
    :goto_0
    return v3

    .line 28
    :cond_3
    :goto_1
    if-nez p0, :cond_4

    return v4

    .line 29
    :cond_4
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RomLookupPolicy;->normalized(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 30
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/RomLookupPolicy;->DRAGON_COMBINED:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 31
    :cond_5
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/RomLookupPolicy;->DRAGON_TITLE:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 32
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p1

    if-eqz p1, :cond_6

    invoke-virtual {p0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RomLookupPolicy;->serial(Ljava/lang/String;)I

    move-result p0

    const/4 p1, 0x3

    if-ne p0, p1, :cond_6

    goto :goto_2

    :cond_6
    move v3, v4

    :goto_2
    return v3
.end method

.method private static fileSerial(Ljava/lang/String;)I
    .locals 4

    .line 43
    const/4 v0, -0x1

    if-nez p0, :cond_0

    return v0

    .line 44
    :cond_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RomLookupPolicy;->normalized(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 45
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/RomLookupPolicy;->COMBINED:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    const/16 v2, 0x66

    if-eqz v1, :cond_1

    return v2

    .line 46
    :cond_1
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/RomLookupPolicy;->TITLE:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 47
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-eqz v3, :cond_2

    const/4 p0, 0x1

    invoke-virtual {v1, p0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RomLookupPolicy;->serial(Ljava/lang/String;)I

    move-result p0

    return p0

    .line 48
    :cond_2
    const-string v1, "dawn of souls"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_3

    move v0, v2

    :cond_3
    return v0
.end method

.method private static normalized(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 51
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "[^a-z0-9]+"

    const-string v1, " "

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static profileSerial(Ljava/lang/String;)I
    .locals 2

    .line 38
    const/4 v0, -0x1

    if-nez p0, :cond_0

    return v0

    .line 39
    :cond_0
    const-string v1, "final_fantasy_i_ii_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/16 p0, 0x66

    return p0

    .line 40
    :cond_1
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/RomLookupPolicy;->PROFILE:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/RomLookupPolicy;->serial(Ljava/lang/String;)I

    move-result v0

    :cond_2
    return v0
.end method

.method public static readableRegisteredPath(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 20
    const/4 v0, 0x0

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "content://"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 21
    :cond_0
    :try_start_0
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v1}, Ljava/io/File;->canRead()Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    move-object p0, v0

    :goto_0
    return-object p0

    .line 22
    :catch_0
    move-exception p0

    return-object v0

    .line 20
    :cond_2
    :goto_1
    return-object v0
.end method

.method private static serial(Ljava/lang/String;)I
    .locals 17

    .line 54
    const-string v15, "xv"

    const-string v16, "xvi"

    const-string v1, "i"

    const-string v2, "ii"

    const-string v3, "iii"

    const-string v4, "iv"

    const-string v5, "v"

    const-string v6, "vi"

    const-string v7, "vii"

    const-string v8, "viii"

    const-string v9, "ix"

    const-string v10, "x"

    const-string v11, "xi"

    const-string v12, "xii"

    const-string v13, "xiii"

    const-string v14, "xiv"

    filled-new-array/range {v1 .. v16}, [Ljava/lang/String;

    move-result-object v0

    .line 55
    const/4 v1, 0x0

    :cond_0
    const/16 v2, 0x10

    if-ge v1, v2, :cond_1

    aget-object v2, v0, v1

    move-object/from16 v3, p0

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    add-int/lit8 v1, v1, 0x1

    if-eqz v2, :cond_0

    return v1

    .line 56
    :cond_1
    move-object/from16 v3, p0

    :try_start_0
    invoke-static/range {p0 .. p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    const/4 v0, -0x1

    return v0
.end method
