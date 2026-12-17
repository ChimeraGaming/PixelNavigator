.class public final Lcom/chimeragaming/pixelnavigator/ui/WizardryDisplayPolicy;
.super Ljava/lang/Object;
.source "WizardryDisplayPolicy.java"


# static fields
.field public static final PROFILE:Ljava/lang/String; = "pixelnavigator-wizardry.cfg"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static prepare(Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy$Store;Ljava/lang/String;II)Ljava/lang/String;
    .locals 28
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 10
    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move/from16 v2, p2

    move/from16 v3, p3

    if-eqz v0, :cond_a

    const-string v4, "/"

    invoke-virtual {v0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_a

    const-string v5, "\\"

    invoke-virtual {v0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_a

    const-string v5, "\n"

    invoke-virtual {v0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_a

    const-string v5, "\r"

    invoke-virtual {v0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_a

    const-string v5, "\u0000"

    invoke-virtual {v0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_a

    const-string v5, "\""

    invoke-virtual {v0, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_a

    const/4 v5, 0x1

    if-lt v2, v5, :cond_a

    if-lt v3, v5, :cond_a

    const v6, 0x8000

    if-gt v2, v6, :cond_a

    if-gt v3, v6, :cond_a

    invoke-virtual {v0, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    array-length v6, v4

    const/4 v7, 0x0

    move v8, v7

    :goto_0
    if-ge v8, v6, :cond_1

    aget-object v9, v4, v8

    const-string v10, "."

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_0

    const-string v10, ".."

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_0

    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid profile path"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 11
    :cond_1
    const/16 v4, 0x2f

    invoke-virtual {v0, v4}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v4

    add-int/2addr v4, v5

    invoke-virtual {v0, v7, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy;->safeName(Ljava/lang/String;)V

    const-string v4, "pixelnavigator-wizardry.cfg"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_9

    invoke-interface {v1, v0}, Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy$Store;->read(Ljava/lang/String;)[B

    move-result-object v8

    if-eqz v8, :cond_8

    array-length v9, v8

    if-eqz v9, :cond_8

    invoke-interface {v1, v4}, Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy$Store;->read(Ljava/lang/String;)[B

    move-result-object v9

    invoke-static {v8}, Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy;->text([B)Ljava/lang/String;

    move-result-object v10

    .line 12
    int-to-double v11, v3

    const-wide/high16 v13, 0x4010000000000000L    # 4.0

    mul-double/2addr v11, v13

    const-wide/high16 v15, 0x4008000000000000L    # 3.0

    div-double/2addr v11, v15

    invoke-static {v11, v12}, Ljava/lang/Math;->round(D)J

    move-result-wide v11

    long-to-int v11, v11

    invoke-static {v2, v11}, Ljava/lang/Math;->min(II)I

    move-result v11

    move-object/from16 v17, v6

    int-to-double v5, v11

    mul-double/2addr v5, v15

    div-double/2addr v5, v13

    invoke-static {v5, v6}, Ljava/lang/Math;->round(D)J

    move-result-wide v5

    long-to-int v5, v5

    invoke-static {v3, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    const-string v6, "aspect_ratio_index"

    const-string v13, "0"

    filled-new-array {v6, v13}, [Ljava/lang/String;

    move-result-object v18

    const-string v6, "video_aspect_ratio"

    const-string v13, "1.333333"

    filled-new-array {v6, v13}, [Ljava/lang/String;

    move-result-object v19

    const-string v6, "video_force_aspect"

    const-string v13, "true"

    filled-new-array {v6, v13}, [Ljava/lang/String;

    move-result-object v20

    const-string v6, "video_scale_integer"

    const-string v13, "false"

    filled-new-array {v6, v13}, [Ljava/lang/String;

    move-result-object v21

    const-string v6, "video_crop_overscan"

    filled-new-array {v6, v13}, [Ljava/lang/String;

    move-result-object v22

    const-string v6, "custom_viewport_width"

    invoke-static {v11}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v14

    filled-new-array {v6, v14}, [Ljava/lang/String;

    move-result-object v23

    const-string v6, "custom_viewport_height"

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v14

    filled-new-array {v6, v14}, [Ljava/lang/String;

    move-result-object v24

    sub-int/2addr v2, v11

    div-int/lit8 v2, v2, 0x2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const-string v6, "custom_viewport_x"

    filled-new-array {v6, v2}, [Ljava/lang/String;

    move-result-object v25

    sub-int v2, v3, v5

    div-int/lit8 v2, v2, 0x2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "custom_viewport_y"

    filled-new-array {v3, v2}, [Ljava/lang/String;

    move-result-object v26

    const-string v2, "config_save_on_exit"

    filled-new-array {v2, v13}, [Ljava/lang/String;

    move-result-object v27

    filled-new-array/range {v18 .. v27}, [[Ljava/lang/String;

    move-result-object v2

    move v3, v7

    :goto_1
    const/16 v5, 0xa

    if-ge v3, v5, :cond_2

    aget-object v5, v2, v3

    aget-object v6, v5, v7

    const/4 v11, 0x1

    aget-object v5, v5, v11

    invoke-static {v10, v6, v5}, Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy;->set(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_2
    const/4 v11, 0x1

    invoke-static {v10}, Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy;->bytes(Ljava/lang/String;)[B

    move-result-object v2

    .line 13
    :try_start_0
    invoke-static {v9, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    if-nez v3, :cond_3

    :try_start_1
    invoke-interface {v1, v4, v2}, Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy$Store;->write(Ljava/lang/String;[B)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    move v5, v11

    goto :goto_2

    :catch_0
    move-exception v0

    move v5, v11

    goto :goto_4

    :cond_3
    move v5, v7

    :goto_2
    :try_start_2
    invoke-interface {v1, v4}, Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy$Store;->read(Ljava/lang/String;)[B

    move-result-object v3

    invoke-static {v3, v2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v1, v0}, Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy$Store;->read(Ljava/lang/String;)[B

    move-result-object v0

    invoke-static {v0, v8}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-eqz v0, :cond_4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v2, v17

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_4
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Shared RetroArch profile changed"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    :goto_3
    throw v0

    :cond_5
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Wizardry display readback failed"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_3

    :catch_1
    move-exception v0

    goto :goto_4

    :catch_2
    move-exception v0

    move v5, v7

    :goto_4
    instance-of v2, v0, Ljava/io/IOException;

    if-eqz v2, :cond_6

    check-cast v0, Ljava/io/IOException;

    move-object v2, v0

    goto :goto_5

    :cond_6
    new-instance v2, Ljava/io/IOException;

    const-string v3, "Wizardry display setup failed"

    invoke-direct {v2, v3, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_5
    if-eqz v5, :cond_7

    :try_start_3
    invoke-static {v1, v4, v9}, Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy;->restore(Lcom/chimeragaming/pixelnavigator/ui/Dq4RendererPolicy$Store;Ljava/lang/String;[B)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    goto :goto_6

    :catch_3
    move-exception v0

    move-object v1, v0

    invoke-virtual {v2, v1}, Ljava/io/IOException;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_7
    :goto_6
    throw v2

    .line 11
    :cond_8
    new-instance v0, Ljava/io/IOException;

    const-string v1, "RetroArch profile missing"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_9
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Base profile required"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 10
    :cond_a
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid Wizardry display profile"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
