.class public final Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter;
.super Ljava/lang/Object;
.source "DragonQuestVActorPainter.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter$Draw;
    }
.end annotation


# static fields
.field static final FRAGMENT:Ljava/lang/String; = "precision highp float;uniform sampler2D uTexture;uniform bool uTextured;varying vec2 vUV;varying vec4 vColor;void main(){vec4 c=(uTextured?texture2D(uTexture,vUV):vec4(1.0))*vColor;if(c.a<0.01)discard;gl_FragColor=clamp(c,0.0,1.0);}"

.field static final VERTEX:Ljava/lang/String; = "attribute vec3 aPosition;attribute vec2 aUV;attribute vec4 aColor;uniform mat4 uMatrix;varying vec2 vUV;varying vec4 vColor;void main(){gl_Position=uMatrix*vec4(aPosition,1.0);vUV=aUV;vColor=aColor;}"


# instance fields
.field matrix:I

.field final models:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter$Draw;",
            ">;>;"
        }
    .end annotation
.end field

.field program:I

.field final textures:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter;->models:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter;->textures:Ljava/util/Map;

    return-void
.end method

.method static shader(ILjava/lang/String;)I
    .locals 2

    .line 14
    invoke-static {p0}, Landroid/opengl/GLES20;->glCreateShader(I)I

    move-result p0

    invoke-static {p0, p1}, Landroid/opengl/GLES20;->glShaderSource(ILjava/lang/String;)V

    invoke-static {p0}, Landroid/opengl/GLES20;->glCompileShader(I)V

    const/4 p1, 0x1

    new-array p1, p1, [I

    const v0, 0x8b81

    const/4 v1, 0x0

    invoke-static {p0, v0, p1, v1}, Landroid/opengl/GLES20;->glGetShaderiv(II[II)V

    aget p1, p1, v1

    if-eqz p1, :cond_0

    return p0

    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-static {p0}, Landroid/opengl/GLES20;->glGetShaderInfoLog(I)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public close()V
    .locals 5

    .line 33
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter;->models:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter$Draw;

    iget v4, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter$Draw;->vertexBuffer:I

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter$Draw;->indexBuffer:I

    filled-new-array {v4, v3}, [I

    move-result-object v3

    const/4 v4, 0x2

    invoke-static {v4, v3, v2}, Landroid/opengl/GLES20;->glDeleteBuffers(I[II)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter;->textures:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v3, 0x1

    filled-new-array {v1}, [I

    move-result-object v1

    invoke-static {v3, v1, v2}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    goto :goto_1

    :cond_2
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter;->models:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter;->textures:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter;->program:I

    if-eqz v0, :cond_3

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter;->program:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    :cond_3
    iput v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter;->program:I

    return-void
.end method

.method public draw(Ljava/util/List;[FLcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Textures;)V
    .locals 26
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Actor;",
            ">;[F",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Textures;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 26
    move-object/from16 v0, p0

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 27
    :cond_0
    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter;->program:I

    invoke-static {v1}, Landroid/opengl/GLES20;->glUseProgram(I)V

    iget v1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter;->matrix:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    move-object/from16 v4, p2

    invoke-static {v1, v2, v3, v4, v3}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    const/16 v1, 0xb71

    invoke-static {v1}, Landroid/opengl/GLES20;->glEnable(I)V

    invoke-static {v2}, Landroid/opengl/GLES20;->glDepthMask(Z)V

    const/16 v1, 0x203

    invoke-static {v1}, Landroid/opengl/GLES20;->glDepthFunc(I)V

    const/16 v1, 0xb44

    invoke-static {v1}, Landroid/opengl/GLES20;->glEnable(I)V

    const/16 v1, 0x405

    invoke-static {v1}, Landroid/opengl/GLES20;->glCullFace(I)V

    const/16 v1, 0x900

    invoke-static {v1}, Landroid/opengl/GLES20;->glFrontFace(I)V

    const/16 v1, 0xbe2

    invoke-static {v1}, Landroid/opengl/GLES20;->glEnable(I)V

    const/16 v4, 0x302

    const/16 v5, 0x303

    invoke-static {v4, v5}, Landroid/opengl/GLES20;->glBlendFunc(II)V

    const v4, 0x84c0

    invoke-static {v4}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter;->program:I

    const-string v5, "uTexture"

    invoke-static {v4, v5}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v4

    invoke-static {v4, v3}, Landroid/opengl/GLES20;->glUniform1i(II)V

    move v4, v3

    :goto_0
    const/4 v5, 0x3

    if-ge v4, v5, :cond_1

    invoke-static {v4}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 28
    :cond_1
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const v7, 0x8893

    const v8, 0x8892

    if-eqz v6, :cond_4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Actor;

    iget-object v9, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Actor;->model:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;

    move-object/from16 v10, p3

    invoke-virtual {v0, v9, v10}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter;->upload(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Textures;)Ljava/util/List;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_1
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_2

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter$Draw;

    .line 29
    iget-object v12, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter$Draw;->part:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel$Part;

    iget-object v13, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActors$Actor;->matrices:[F

    iget-object v14, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter$Draw;->vertices:Ljava/nio/FloatBuffer;

    invoke-virtual {v12, v13, v14}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel$Part;->skin([FLjava/nio/FloatBuffer;)V

    iget v12, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter$Draw;->vertexBuffer:I

    invoke-static {v8, v12}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    iget-object v12, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter$Draw;->part:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel$Part;

    iget v12, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel$Part;->count:I

    mul-int/lit8 v12, v12, 0x24

    iget-object v13, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter$Draw;->vertices:Ljava/nio/FloatBuffer;

    const v14, 0x88e0

    invoke-static {v8, v12, v13, v14}, Landroid/opengl/GLES20;->glBufferData(IILjava/nio/Buffer;I)V

    iget v12, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter$Draw;->indexBuffer:I

    invoke-static {v7, v12}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    const/16 v12, 0xde1

    iget v13, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter$Draw;->texture:I

    invoke-static {v12, v13}, Landroid/opengl/GLES20;->glBindTexture(II)V

    iget v12, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter;->program:I

    const-string v13, "uTextured"

    invoke-static {v12, v13}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v12

    iget v13, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter$Draw;->texture:I

    if-nez v13, :cond_3

    move v13, v3

    goto :goto_2

    :cond_3
    move v13, v2

    :goto_2
    invoke-static {v12, v13}, Landroid/opengl/GLES20;->glUniform1i(II)V

    const/16 v18, 0x24

    const/16 v19, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x3

    const/16 v16, 0x1406

    const/16 v17, 0x0

    invoke-static/range {v14 .. v19}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZII)V

    const/16 v24, 0x24

    const/16 v25, 0xc

    const/16 v20, 0x1

    const/16 v21, 0x2

    const/16 v22, 0x1406

    const/16 v23, 0x0

    invoke-static/range {v20 .. v25}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZII)V

    const/16 v16, 0x24

    const/16 v17, 0x14

    const/4 v12, 0x2

    const/4 v13, 0x4

    const/16 v14, 0x1406

    const/4 v15, 0x0

    invoke-static/range {v12 .. v17}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZII)V

    iget-object v11, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter$Draw;->part:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel$Part;

    iget-object v11, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel$Part;->indices:Ljava/nio/ShortBuffer;

    invoke-virtual {v11}, Ljava/nio/ShortBuffer;->capacity()I

    move-result v11

    const/16 v12, 0x1403

    invoke-static {v13, v11, v12, v3}, Landroid/opengl/GLES20;->glDrawElements(IIII)V

    .line 30
    goto :goto_1

    .line 31
    :cond_4
    move v2, v3

    :goto_3
    if-ge v2, v5, :cond_5

    invoke-static {v2}, Landroid/opengl/GLES20;->glDisableVertexAttribArray(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_5
    invoke-static {v8, v3}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    invoke-static {v7, v3}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    invoke-static {v1}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 32
    return-void
.end method

.method public initialize()V
    .locals 7

    .line 15
    const v0, 0x8b31

    const-string v1, "attribute vec3 aPosition;attribute vec2 aUV;attribute vec4 aColor;uniform mat4 uMatrix;varying vec2 vUV;varying vec4 vColor;void main(){gl_Position=uMatrix*vec4(aPosition,1.0);vUV=aUV;vColor=aColor;}"

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter;->shader(ILjava/lang/String;)I

    move-result v0

    const v1, 0x8b30

    const-string v2, "precision highp float;uniform sampler2D uTexture;uniform bool uTextured;varying vec2 vUV;varying vec4 vColor;void main(){vec4 c=(uTextured?texture2D(uTexture,vUV):vec4(1.0))*vColor;if(c.a<0.01)discard;gl_FragColor=clamp(c,0.0,1.0);}"

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter;->shader(ILjava/lang/String;)I

    move-result v1

    invoke-static {}, Landroid/opengl/GLES20;->glCreateProgram()I

    move-result v2

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter;->program:I

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter;->program:I

    invoke-static {v2, v0}, Landroid/opengl/GLES20;->glAttachShader(II)V

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter;->program:I

    invoke-static {v2, v1}, Landroid/opengl/GLES20;->glAttachShader(II)V

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter;->program:I

    const-string v3, "aPosition"

    const/4 v4, 0x0

    invoke-static {v2, v4, v3}, Landroid/opengl/GLES20;->glBindAttribLocation(IILjava/lang/String;)V

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter;->program:I

    const-string v3, "aUV"

    const/4 v5, 0x1

    invoke-static {v2, v5, v3}, Landroid/opengl/GLES20;->glBindAttribLocation(IILjava/lang/String;)V

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter;->program:I

    const/4 v3, 0x2

    const-string v6, "aColor"

    invoke-static {v2, v3, v6}, Landroid/opengl/GLES20;->glBindAttribLocation(IILjava/lang/String;)V

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter;->program:I

    invoke-static {v2}, Landroid/opengl/GLES20;->glLinkProgram(I)V

    invoke-static {v0}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    invoke-static {v1}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    new-array v0, v5, [I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter;->program:I

    const v2, 0x8b82

    invoke-static {v1, v2, v0, v4}, Landroid/opengl/GLES20;->glGetProgramiv(II[II)V

    aget v0, v0, v4

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter;->program:I

    const-string v1, "uMatrix"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter;->matrix:I

    return-void

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter;->program:I

    invoke-static {v1}, Landroid/opengl/GLES20;->glGetProgramInfoLog(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method upload(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Textures;)Ljava/util/List;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Textures;",
            ")",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter$Draw;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 17
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter;->models:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 18
    const/4 v1, 0x2

    const/4 v2, 0x0

    :try_start_0
    iget-object v3, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel;->parts:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel$Part;

    .line 19
    new-instance v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter$Draw;

    invoke-direct {v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter$Draw;-><init>()V

    iput-object v4, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter$Draw;->part:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel$Part;

    iget v6, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel$Part;->count:I

    mul-int/lit8 v6, v6, 0x24

    invoke-static {v6}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v6

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v6

    invoke-virtual {v6}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v6

    iput-object v6, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter$Draw;->vertices:Ljava/nio/FloatBuffer;

    new-array v6, v1, [I

    invoke-static {v1, v6, v2}, Landroid/opengl/GLES20;->glGenBuffers(I[II)V

    aget v7, v6, v2

    iput v7, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter$Draw;->vertexBuffer:I

    const/4 v7, 0x1

    aget v6, v6, v7

    iput v6, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter$Draw;->indexBuffer:I

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget v6, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter$Draw;->indexBuffer:I

    const v8, 0x8893

    invoke-static {v8, v6}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    iget-object v6, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel$Part;->indices:Ljava/nio/ShortBuffer;

    invoke-virtual {v6, v2}, Ljava/nio/ShortBuffer;->position(I)Ljava/nio/Buffer;

    iget-object v6, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel$Part;->indices:Ljava/nio/ShortBuffer;

    invoke-virtual {v6}, Ljava/nio/ShortBuffer;->capacity()I

    move-result v6

    mul-int/2addr v6, v1

    iget-object v9, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel$Part;->indices:Ljava/nio/ShortBuffer;

    const v10, 0x88e4

    invoke-static {v8, v6, v9, v10}, Landroid/opengl/GLES20;->glBufferData(IILjava/nio/Buffer;I)V

    .line 20
    iget-object v6, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel$Part;->texture:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    goto :goto_1

    :cond_1
    iget-object v6, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter;->textures:Ljava/util/Map;

    iget-object v8, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel$Part;->texture:Ljava/lang/String;

    invoke-interface {v6, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    :goto_1
    if-nez v6, :cond_3

    iget-object v6, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel$Part;->texture:Ljava/lang/String;

    invoke-interface {p2, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Textures;->load(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v6

    if-eqz v6, :cond_2

    new-array v8, v7, [I

    invoke-static {v7, v8, v2}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    aget v7, v8, v2

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    iget-object v8, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter;->textures:Ljava/util/Map;

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorModel$Part;->texture:Ljava/lang/String;

    invoke-interface {v8, v4, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/16 v8, 0xde1

    invoke-static {v8, v4}, Landroid/opengl/GLES20;->glBindTexture(II)V

    const/16 v4, 0x2801

    const/16 v9, 0x2601

    invoke-static {v8, v4, v9}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    const/16 v4, 0x2800

    invoke-static {v8, v4, v9}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    const/16 v4, 0x2802

    const/16 v9, 0x2901

    invoke-static {v8, v4, v9}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    const/16 v4, 0x2803

    invoke-static {v8, v4, v9}, Landroid/opengl/GLES20;->glTexParameteri(III)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-static {v8, v2, v6, v2}, Landroid/opengl/GLUtils;->texImage2D(IILandroid/graphics/Bitmap;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->recycle()V

    move-object v6, v7

    goto :goto_3

    :catchall_0
    move-exception p1

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->recycle()V

    :goto_2
    throw p1

    :cond_2
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Native character texture missing"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    goto :goto_2

    .line 21
    :cond_3
    :goto_3
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v4

    iput v4, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter$Draw;->texture:I

    .line 22
    goto/16 :goto_0

    :cond_4
    invoke-static {}, Landroid/opengl/GLES20;->glGetError()I

    move-result p2

    if-nez p2, :cond_5

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter;->models:Ljava/util/Map;

    invoke-interface {p2, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0

    :cond_5
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Native character GPU upload"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0

    .line 23
    :catch_0
    move-exception p1

    goto :goto_4

    :catch_1
    move-exception p1

    :goto_4
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_5
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter$Draw;

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter$Draw;->vertexBuffer:I

    iget v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVActorPainter$Draw;->indexBuffer:I

    filled-new-array {v3, v0}, [I

    move-result-object v0

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glDeleteBuffers(I[II)V

    goto :goto_5

    :cond_6
    throw p1
.end method
