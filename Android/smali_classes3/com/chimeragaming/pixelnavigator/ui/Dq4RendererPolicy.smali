.class public final Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy;
.super Ljava/lang/Object;
.source "Dq4RendererPolicy.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy$Store;
    }
.end annotation


# static fields
.field public static final OPTIONS:Ljava/lang/String; = "pixelnavigator-dragon-quest-iv.opt"

.field public static final PROFILE:Ljava/lang/String; = "pixelnavigator-dragon-quest-iv.cfg"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static bytes(Ljava/lang/String;)[B
    .locals 1

    .line 45
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    return-object p0
.end method

.method public static prepare(Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy$Store;Ljava/lang/String;)Ljava/lang/String;
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 48
    const-string v0, "Invalid RetroArch profile path"

    if-eqz p1, :cond_10

    const-string v1, "/"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_10

    const-string v2, "\\"

    invoke-virtual {p1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_10

    const-string v2, "\u0000"

    invoke-virtual {p1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_10

    const-string v2, "\n"

    invoke-virtual {p1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_10

    const-string v2, "\r"

    invoke-virtual {p1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_10

    const-string v2, "\""

    invoke-virtual {p1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_10

    .line 49
    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, v3, :cond_1

    aget-object v6, v2, v5

    const-string v7, "."

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_0

    const-string v7, ".."

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_0

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/io/IOException;

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 50
    :cond_1
    const/16 v0, 0x2f

    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    const/4 v2, 0x1

    add-int/2addr v0, v2

    invoke-virtual {p1, v4, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy;->safeName(Ljava/lang/String;)V

    .line 51
    const-string v0, "pixelnavigator-dragon-quest-iv.cfg"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_f

    const-string v5, "pixelnavigator-dragon-quest-iv.opt"

    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_f

    .line 52
    invoke-interface {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy$Store;->read(Ljava/lang/String;)[B

    move-result-object v6

    if-eqz v6, :cond_e

    array-length v7, v6

    if-eqz v7, :cond_e

    invoke-static {v6}, Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy;->text([B)Ljava/lang/String;

    move-result-object v7

    .line 53
    invoke-interface {p0, v5}, Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy$Store;->read(Ljava/lang/String;)[B

    move-result-object v8

    invoke-interface {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy$Store;->read(Ljava/lang/String;)[B

    move-result-object v9

    .line 54
    const-string v10, "core_options_path"

    if-nez v8, :cond_4

    invoke-static {v7, v10}, Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy;->value(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_2

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v12

    invoke-virtual {v11, v12}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v11

    goto :goto_1

    :cond_2
    const-string v11, ""

    .line 55
    :goto_1
    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_3

    invoke-virtual {v11, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {v11, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    invoke-static {v11}, Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy;->safeName(Ljava/lang/String;)V

    invoke-interface {p0, v11}, Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy$Store;->read(Ljava/lang/String;)[B

    move-result-object v1

    goto :goto_2

    .line 56
    :cond_3
    move-object v1, v8

    :goto_2
    if-nez v1, :cond_5

    const-string v1, "retroarch-core-options.cfg"

    invoke-interface {p0, v1}, Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy$Store;->read(Ljava/lang/String;)[B

    move-result-object v1

    goto :goto_3

    .line 54
    :cond_4
    move-object v1, v8

    .line 58
    :cond_5
    :goto_3
    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy;->text([B)Ljava/lang/String;

    move-result-object v1

    const-string v11, "swanstation_GPU_Renderer"

    const-string v12, "Software"

    invoke-static {v1, v11, v12}, Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy;->bytes(Ljava/lang/String;)[B

    move-result-object v1

    .line 59
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v7, v10, v11}, Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 60
    const-string v10, "global_core_options"

    const-string v11, "true"

    invoke-static {v7, v10, v11}, Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v10, "game_specific_options"

    const-string v11, "false"

    invoke-static {v7, v10, v11}, Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 61
    const-string v10, "config_save_on_exit"

    invoke-static {v7, v10, v11}, Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy;->bytes(Ljava/lang/String;)[B

    move-result-object v7

    .line 62
    nop

    .line 64
    :try_start_0
    invoke-static {v8, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v10
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3

    if-nez v10, :cond_6

    :try_start_1
    invoke-interface {p0, v5, v1}, Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy$Store;->write(Ljava/lang/String;[B)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    move v10, v2

    goto :goto_4

    .line 70
    :catch_0
    move-exception p1

    move v10, v2

    goto :goto_6

    .line 64
    :cond_6
    move v10, v4

    .line 65
    :goto_4
    :try_start_2
    invoke-interface {p0, v5}, Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy$Store;->read(Ljava/lang/String;)[B

    move-result-object v11

    invoke-static {v11, v1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_a

    .line 66
    invoke-static {v9, v7}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    if-nez v1, :cond_7

    :try_start_3
    invoke-interface {p0, v0, v7}, Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy$Store;->write(Ljava/lang/String;[B)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    move v4, v2

    goto :goto_5

    .line 70
    :catch_1
    move-exception p1

    move v4, v2

    goto :goto_6

    .line 67
    :cond_7
    :goto_5
    :try_start_4
    invoke-interface {p0, v0}, Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy$Store;->read(Ljava/lang/String;)[B

    move-result-object v1

    invoke-static {v1, v7}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 68
    invoke-interface {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy$Store;->read(Ljava/lang/String;)[B

    move-result-object p1

    invoke-static {p1, v6}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p1

    if-eqz p1, :cond_8

    .line 69
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 68
    :cond_8
    new-instance p1, Ljava/io/IOException;

    const-string v1, "Base RetroArch profile changed during setup"

    invoke-direct {p1, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 67
    :cond_9
    new-instance p1, Ljava/io/IOException;

    const-string v1, "DQ4 launch profile readback failed"

    invoke-direct {p1, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 65
    :cond_a
    new-instance p1, Ljava/io/IOException;

    const-string v1, "DQ4 display settings readback failed"

    invoke-direct {p1, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    .line 70
    :catch_2
    move-exception p1

    goto :goto_6

    :catch_3
    move-exception p1

    move v10, v4

    .line 71
    :goto_6
    instance-of v1, p1, Ljava/io/IOException;

    if-eqz v1, :cond_b

    check-cast p1, Ljava/io/IOException;

    goto :goto_7

    :cond_b
    new-instance v1, Ljava/io/IOException;

    const-string v2, "DQ4 profile access failed"

    invoke-direct {v1, v2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    move-object p1, v1

    .line 72
    :goto_7
    if-eqz v4, :cond_c

    :try_start_5
    invoke-static {p0, v0, v9}, Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy;->restore(Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy$Store;Ljava/lang/String;[B)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_4

    goto :goto_8

    :catch_4
    move-exception v0

    invoke-virtual {p1, v0}, Ljava/io/IOException;->addSuppressed(Ljava/lang/Throwable;)V

    .line 73
    :cond_c
    :goto_8
    if-eqz v10, :cond_d

    :try_start_6
    invoke-static {p0, v5, v8}, Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy;->restore(Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy$Store;Ljava/lang/String;[B)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_5

    goto :goto_9

    :catch_5
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/io/IOException;->addSuppressed(Ljava/lang/Throwable;)V

    .line 74
    :cond_d
    :goto_9
    throw p1

    .line 52
    :cond_e
    new-instance p0, Ljava/io/IOException;

    const-string p1, "RetroArch profile is missing"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 51
    :cond_f
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Base RetroArch profile is required"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 48
    :cond_10
    new-instance p0, Ljava/io/IOException;

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static restore(Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy$Store;Ljava/lang/String;[B)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 46
    if-nez p2, :cond_0

    invoke-interface {p0, p1}, Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy$Store;->remove(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    invoke-interface {p0, p1, p2}, Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy$Store;->write(Ljava/lang/String;[B)V

    :goto_0
    return-void
.end method

.method static safeName(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 43
    if-eqz p0, :cond_0

    const-string v0, "[A-Za-z0-9_. -]+"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "."

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, ".."

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    .line 44
    return-void

    .line 43
    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Invalid profile filename"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 31
    const/16 v0, 0x22

    invoke-virtual {p2, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_9

    const/16 v0, 0xa

    invoke-virtual {p2, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gez v1, :cond_9

    const/16 v1, 0xd

    invoke-virtual {p2, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-gez v1, :cond_9

    const/4 v1, 0x0

    invoke-virtual {p2, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-gez v2, :cond_9

    .line 32
    const-string v2, "\r\n"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    const-string v4, "\n"

    if-eqz v3, :cond_0

    move-object v3, v2

    goto :goto_0

    :cond_0
    move-object v3, v4

    :goto_0
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " = \""

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v5, "\""

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 33
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "^\\s*"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {p1}, Ljava/util/regex/Pattern;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v5, "\\s*=.*$"

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object p1

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 34
    const-string v6, "(?<=\\n)"

    const/4 v7, -0x1

    invoke-virtual {p0, v6, v7}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    array-length v6, p0

    move v7, v1

    move v8, v7

    :goto_1
    const/4 v9, 0x1

    if-ge v7, v6, :cond_6

    aget-object v10, p0, v7

    .line 35
    invoke-virtual {v10, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_1

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v11

    add-int/lit8 v11, v11, -0x2

    :goto_2
    invoke-virtual {v10, v1, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v11

    goto :goto_3

    :cond_1
    invoke-virtual {v10, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_2

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v11

    sub-int/2addr v11, v9

    goto :goto_2

    :cond_2
    move-object v11, v10

    .line 36
    :goto_3
    invoke-virtual {p1, v11}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v11

    invoke-virtual {v11}, Ljava/util/regex/Matcher;->matches()Z

    move-result v11

    if-eqz v11, :cond_4

    if-nez v8, :cond_5

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_3
    move v8, v9

    goto :goto_4

    .line 37
    :cond_4
    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 34
    :cond_5
    :goto_4
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 39
    :cond_6
    if-nez v8, :cond_8

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-lez p0, :cond_7

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    sub-int/2addr p0, v9

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result p0

    if-eq p0, v0, :cond_7

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_7
    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 40
    :cond_8
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 31
    :cond_9
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Invalid profile value"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static text([B)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 21
    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    .line 22
    :cond_0
    array-length v0, p0

    const/high16 v1, 0x200000

    if-gt v0, v1, :cond_2

    .line 23
    :try_start_0
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0}, Ljava/nio/charset/Charset;->newDecoder()Ljava/nio/charset/CharsetDecoder;

    move-result-object v0

    sget-object v1, Ljava/nio/charset/CodingErrorAction;->REPORT:Ljava/nio/charset/CodingErrorAction;

    invoke-virtual {v0, v1}, Ljava/nio/charset/CharsetDecoder;->onMalformedInput(Ljava/nio/charset/CodingErrorAction;)Ljava/nio/charset/CharsetDecoder;

    move-result-object v0

    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/nio/charset/CharsetDecoder;->decode(Ljava/nio/ByteBuffer;)Ljava/nio/CharBuffer;

    move-result-object p0

    invoke-virtual {p0}, Ljava/nio/CharBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "\ufeff"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    return-object p0

    .line 24
    :catch_0
    move-exception p0

    new-instance v0, Ljava/io/IOException;

    const-string v1, "RetroArch profile is not UTF-8 text"

    invoke-direct {v0, v1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0

    .line 22
    :cond_2
    new-instance p0, Ljava/io/IOException;

    const-string v0, "RetroArch profile is too large"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static value(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 27
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "(?m)^\\s*"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p1}, Ljava/util/regex/Pattern;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\\s*=\\s*\"([^\"\\r\\n]*)\""

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 28
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const-string p0, ""

    :goto_0
    return-object p0
.end method
