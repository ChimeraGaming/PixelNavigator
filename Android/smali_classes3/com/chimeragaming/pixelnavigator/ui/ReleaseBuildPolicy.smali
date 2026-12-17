.class public final Lcom/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy;
.super Ljava/lang/Object;
.source "ReleaseBuildPolicy.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy$Build;
    }
.end annotation


# static fields
.field private static final MARKER:Ljava/util/regex/Pattern;

.field private static final PREFIX:Ljava/lang/String; = "<!-- PixelNavigator"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 9
    const-string v0, "<!-- PixelNavigator versionName=([0-9]+(?:\\.[0-9]+){1,3}(?:-[0-9A-Za-z][0-9A-Za-z.-]*)?) versionCode=([1-9][0-9]{0,18}) -->"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy;->MARKER:Ljava/util/regex/Pattern;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static bodyText(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 29
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy;->parse(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy$Build;

    move-result-object v0

    if-nez v0, :cond_0

    return-object p0

    :cond_0
    sget-object v0, Lcom/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy;->MARKER:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-nez v1, :cond_1

    return-object p0

    .line 30
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->start()I

    move-result v3

    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->end()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static compare(Lcom/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy$Build;JI)I
    .locals 2

    .line 25
    if-eqz p0, :cond_1

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-gtz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-wide v0, p0, Lcom/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy$Build;->versionCode:J

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Long;->compare(JJ)I

    move-result p3

    :cond_1
    :goto_0
    return p3
.end method

.method public static compare(Ljava/lang/String;JI)I
    .locals 0

    .line 23
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy;->parse(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy$Build;

    move-result-object p0

    invoke-static {p0, p1, p2, p3}, Lcom/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy;->compare(Lcom/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy$Build;JI)I

    move-result p0

    return p0
.end method

.method public static parse(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy$Build;
    .locals 5

    .line 17
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    const-string v1, "<!-- PixelNavigator"

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    .line 18
    if-ltz v2, :cond_4

    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    if-eq v2, v1, :cond_1

    goto :goto_1

    .line 19
    :cond_1
    sget-object v1, Lcom/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy;->MARKER:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->start()I

    move-result v1

    if-eq v1, v2, :cond_2

    goto :goto_0

    .line 20
    :cond_2
    :try_start_0
    new-instance v1, Lcom/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy$Build;

    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    invoke-virtual {p0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v3

    invoke-direct {v1, v2, v3, v4, v0}, Lcom/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy$Build;-><init>(Ljava/lang/String;JLcom/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy$1;)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    .line 21
    :catch_0
    move-exception p0

    return-object v0

    .line 19
    :cond_3
    :goto_0
    return-object v0

    .line 18
    :cond_4
    :goto_1
    return-object v0
.end method

.method public static versionName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 27
    invoke-static {p0}, Lcom/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy;->parse(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy$Build;

    move-result-object p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy$Build;->versionName:Ljava/lang/String;

    :goto_0
    return-object p1
.end method
