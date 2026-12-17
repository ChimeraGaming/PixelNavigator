.class public final Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog;
.super Ljava/lang/Object;
.source "ReleaseChannelCatalog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Version;,
        Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;
    }
.end annotation


# static fields
.field private static final PART:Ljava/util/regex/Pattern;

.field private static final VERSION:Ljava/util/regex/Pattern;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 12
    const-string v0, "^[vV]?(\\d+(?:\\.\\d+){1,3})(?:-([0-9A-Za-z][0-9A-Za-z.-]*))?$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog;->VERSION:Ljava/util/regex/Pattern;

    .line 13
    const-string v0, "[A-Za-z]+|\\d+"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog;->PART:Ljava/util/regex/Pattern;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static compare(Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;)I
    .locals 4

    .line 62
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;->access$100(Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;)Lcom/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy$Build;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;->access$100(Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;)Lcom/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy$Build;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;->access$100(Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;)Lcom/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy$Build;

    move-result-object v0

    iget-wide v0, v0, Lcom/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy$Build;->versionCode:J

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;->access$100(Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;)Lcom/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy$Build;

    move-result-object v2

    iget-wide v2, v2, Lcom/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy$Build;->versionCode:J

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Long;->compare(JJ)I

    move-result v0

    if-eqz v0, :cond_0

    return v0

    .line 63
    :cond_0
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;->access$200(Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;)Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Version;

    move-result-object p0

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;->access$200(Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;)Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Version;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog;->compare(Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Version;Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Version;)I

    move-result p0

    return p0
.end method

.method private static compare(Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Version;Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Version;)I
    .locals 7

    .line 73
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/4 v2, 0x4

    if-ge v1, v2, :cond_1

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Version;->number:[I

    aget v2, v2, v1

    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Version;->number:[I

    aget v3, v3, v1

    if-eq v2, v3, :cond_0

    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Version;->number:[I

    aget p0, p0, v1

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Version;->number:[I

    aget p1, p1, v1

    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 74
    :cond_1
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Version;->suffix:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    iget-object p0, p1, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Version;->suffix:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    xor-int/2addr p0, v2

    return p0

    .line 75
    :cond_2
    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Version;->suffix:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const/4 v3, -0x1

    if-eqz v1, :cond_3

    return v3

    .line 76
    :cond_3
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog;->PART:Ljava/util/regex/Pattern;

    iget-object p0, p0, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Version;->suffix:Ljava/lang/String;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog;->PART:Ljava/util/regex/Pattern;

    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Version;->suffix:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    .line 78
    :goto_1
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    .line 79
    if-eqz v1, :cond_a

    if-nez v4, :cond_4

    goto :goto_3

    .line 80
    :cond_4
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-static {v5}, Ljava/lang/Character;->isDigit(C)Z

    move-result v5

    invoke-virtual {v4, v0}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v6}, Ljava/lang/Character;->isDigit(C)Z

    move-result v6

    .line 82
    if-eqz v5, :cond_6

    if-eqz v6, :cond_6

    .line 83
    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog;->trimZeroes(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v4}, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog;->trimZeroes(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 84
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v5

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    if-ne v5, v6, :cond_5

    invoke-virtual {v1, v4}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v1

    goto :goto_2

    :cond_5
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    invoke-static {v1, v4}, Ljava/lang/Integer;->compare(II)I

    move-result v1

    goto :goto_2

    .line 85
    :cond_6
    if-eq v5, v6, :cond_8

    if-eqz v5, :cond_7

    move v1, v3

    goto :goto_2

    :cond_7
    move v1, v2

    goto :goto_2

    .line 86
    :cond_8
    invoke-virtual {v1, v4}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v1

    .line 87
    :goto_2
    if-eqz v1, :cond_9

    return v1

    .line 88
    :cond_9
    goto :goto_1

    .line 79
    :cond_a
    :goto_3
    if-eqz v1, :cond_b

    move v0, v2

    goto :goto_4

    :cond_b
    if-eqz v4, :cond_c

    move v0, v3

    :cond_c
    :goto_4
    return v0
.end method

.method public static newer(Lorg/json/JSONArray;Ljava/lang/String;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;",
            ">;"
        }
    .end annotation

    .line 38
    const-wide/16 v0, -0x1

    invoke-static {p0, p1, v0, v1}, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog;->newer(Lorg/json/JSONArray;Ljava/lang/String;J)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static newer(Lorg/json/JSONArray;Ljava/lang/String;J)Ljava/util/List;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            "Ljava/lang/String;",
            "J)",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;",
            ">;"
        }
    .end annotation

    .line 40
    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog;->version(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Version;

    move-result-object p1

    .line 41
    if-eqz p1, :cond_a

    .line 42
    nop

    .line 43
    const/4 v0, 0x0

    const/4 v1, 0x0

    move v2, v1

    move-object v1, v0

    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_7

    .line 44
    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    .line 45
    if-eqz v5, :cond_6

    const-string v3, "draft"

    invoke-virtual {v5, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_1

    .line 46
    :cond_0
    const-string v3, "tag_name"

    const-string v4, ""

    invoke-virtual {v5, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 47
    invoke-static {v6}, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog;->version(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Version;

    move-result-object v8

    .line 48
    if-nez v8, :cond_1

    goto :goto_1

    .line 49
    :cond_1
    const-string v3, "body"

    invoke-virtual {v5, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy;->parse(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy$Build;

    move-result-object v9

    .line 50
    invoke-static {v8, p1}, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog;->compare(Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Version;Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Version;)I

    move-result v3

    invoke-static {v9, p2, p3, v3}, Lcom/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy;->compare(Lcom/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy$Build;JI)I

    move-result v3

    if-gtz v3, :cond_2

    goto :goto_1

    .line 51
    :cond_2
    const-string v3, "prerelease"

    invoke-virtual {v5, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v3

    .line 52
    new-instance v11, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;

    const/4 v10, 0x0

    move-object v4, v11

    move v7, v3

    invoke-direct/range {v4 .. v10}, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;-><init>(Lorg/json/JSONObject;Ljava/lang/String;ZLcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Version;Lcom/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy$Build;Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$1;)V

    .line 53
    if-eqz v3, :cond_4

    if-eqz v1, :cond_3

    invoke-static {v11, v1}, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog;->compare(Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;)I

    move-result v3

    if-lez v3, :cond_6

    :cond_3
    move-object v1, v11

    goto :goto_1

    .line 54
    :cond_4
    if-eqz v0, :cond_5

    invoke-static {v11, v0}, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog;->compare(Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Choice;)I

    move-result v3

    if-lez v3, :cond_6

    :cond_5
    move-object v0, v11

    .line 43
    :cond_6
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 56
    :cond_7
    new-instance p0, Ljava/util/ArrayList;

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(I)V

    .line 57
    if-eqz v0, :cond_8

    invoke-interface {p0, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 58
    :cond_8
    if-eqz v1, :cond_9

    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 59
    :cond_9
    return-object p0

    .line 41
    :cond_a
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Installed app version is unavailable."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static trimZeroes(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 90
    const/4 v0, 0x0

    :goto_0
    add-int/lit8 v1, v0, 0x1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_0

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x30

    if-ne v2, v3, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static version(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Version;
    .locals 4

    .line 66
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 67
    :cond_0
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog;->VERSION:Ljava/util/regex/Pattern;

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 68
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-nez v1, :cond_1

    return-object v0

    .line 69
    :cond_1
    :try_start_0
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Version;

    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    invoke-virtual {p0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, v2, p0}, Lcom/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog$Version;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    .line 70
    :catch_0
    move-exception p0

    return-object v0
.end method
