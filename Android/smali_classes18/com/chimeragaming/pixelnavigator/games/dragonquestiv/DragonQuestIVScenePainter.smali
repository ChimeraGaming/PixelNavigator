.class final Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;
.super Ljava/lang/Object;
.source "DragonQuestIVScenePainter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Actor;
    }
.end annotation


# static fields
.field static final FRAGMENT:Ljava/lang/String; = "precision highp float;uniform sampler2D uTexture;uniform float uColorScale;uniform float uPass;uniform float uRawTexture;uniform float uForegroundScale;varying vec2 vUV;varying vec3 vColor;void main(){vec4 c=texture2D(uTexture,fract(vUV));if(c.a<0.001)discard;if(uPass>0.5&&uPass<1.5&&c.a<0.75)discard;if(uPass>1.5&&uPass<2.5&&c.a>0.75)discard;vec3 color=c.rgb*(uRawTexture>0.5?vec3(1.0):vColor*uColorScale);gl_FragColor=vec4(color*uForegroundScale,1.0);}"

.field static final OFFSETS:[I

.field static final SIZES:[I

.field static final VERTEX:Ljava/lang/String; = "attribute vec3 aPosition;attribute vec3 aAnchor;attribute vec2 aUV;attribute vec3 aColor;uniform mat4 uProjection;uniform vec2 uRight;uniform float uBillboard;uniform float uVertical;uniform float uBias;varying vec2 vUV;varying vec3 vColor;void main(){vec3 p=aPosition;if(uBillboard>0.5)p=aAnchor+vec3(aPosition.x*uRight.x-aPosition.z*uRight.y,aPosition.y*(abs(aPosition.z)<0.001?uVertical:1.0),aPosition.x*uRight.y+aPosition.z*uRight.x);gl_Position=uProjection*vec4(p,1.0);gl_Position.z+=uBias;vUV=aUV;vColor=aColor;}"


# instance fields
.field final actorVertices:Ljava/nio/FloatBuffer;

.field bias:I

.field billboard:I

.field billboardVertical:F

.field buffers:[I

.field colorScale:I

.field final effectTextures:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field foregroundScale:I

.field height:I

.field volatile lastProjection:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;

.field loaded:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;

.field volatile nativeEffectQuads:I

.field volatile nativeTextureUpdates:I

.field volatile nativeTileQuads:I

.field pass:I

.field program:I

.field projection:I

.field rawTexture:I

.field right:I

.field final sprites:Ljava/util/IdentityHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/IdentityHashMap<",
            "Landroid/graphics/Bitmap;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final texturePhases:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field textures:[I

.field vertical:I

.field white:I

.field width:I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 11
    const/4 v0, 0x6

    const/16 v1, 0x8

    const/4 v2, 0x0

    const/4 v3, 0x3

    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->OFFSETS:[I

    const/4 v0, 0x2

    filled-new-array {v3, v3, v0, v3}, [I

    move-result-object v0

    sput-object v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->SIZES:[I

    return-void
.end method

.method constructor <init>()V
    .locals 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->effectTextures:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->texturePhases:Ljava/util/Map;

    .line 16
    new-instance v0, Ljava/util/IdentityHashMap;

    invoke-direct {v0}, Ljava/util/IdentityHashMap;-><init>()V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->sprites:Ljava/util/IdentityHashMap;

    .line 17
    const/16 v0, 0x108

    invoke-static {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->direct(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->actorVertices:Ljava/nio/FloatBuffer;

    .line 18
    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->billboardVertical:F

    return-void
.end method

.method static parameters()V
    .locals 3

    .line 28
    const/16 v0, 0xde1

    const/16 v1, 0x2801

    const/16 v2, 0x2600

    invoke-static {v0, v1, v2}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    const/16 v1, 0x2800

    invoke-static {v0, v1, v2}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    const/16 v1, 0x2802

    const v2, 0x812f

    invoke-static {v0, v1, v2}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    const/16 v1, 0x2803

    invoke-static {v0, v1, v2}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    return-void
.end method

.method static shader(ILjava/lang/String;)I
    .locals 2

    .line 26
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

.method static texture(IILjava/nio/Buffer;)I
    .locals 13

    .line 27
    const/4 v0, 0x1

    new-array v1, v0, [I

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    const/16 v0, 0xde1

    aget v3, v1, v2

    invoke-static {v0, v3}, Landroid/opengl/GLES20;->glBindTexture(II)V

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->parameters()V

    const/16 v10, 0x1908

    const/16 v11, 0x1401

    const/16 v4, 0xde1

    const/4 v5, 0x0

    const/16 v6, 0x1908

    const/4 v9, 0x0

    move v7, p0

    move v8, p1

    move-object v12, p2

    invoke-static/range {v4 .. v12}, Landroid/opengl/GLES20;->glTexImage2D(IIIIIIIILjava/nio/Buffer;)V

    aget p0, v1, v2

    return p0
.end method


# virtual methods
.method draw(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;Ljava/util/List;IIFFFZ)V
    .locals 27
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;",
            "Ljava/util/List<",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Actor;",
            ">;IIFFFZ)V"
        }
    .end annotation

    .line 36
    move-object/from16 v8, p0

    move-object/from16 v7, p1

    move-object/from16 v6, p2

    move/from16 v5, p4

    move/from16 v4, p5

    iput v5, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->width:I

    iput v4, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->height:I

    const/4 v3, 0x1

    invoke-static {v3}, Landroid/opengl/GLES20;->glDepthMask(Z)V

    const/16 v18, 0xbe2

    invoke-static/range {v18 .. v18}, Landroid/opengl/GLES20;->glDisable(I)V

    const/4 v2, 0x0

    invoke-static {v2, v2, v5, v4}, Landroid/opengl/GLES20;->glViewport(IIII)V

    const/16 v0, 0x4100

    invoke-static {v0}, Landroid/opengl/GLES20;->glClear(I)V

    if-lt v5, v3, :cond_1a

    if-lt v4, v3, :cond_1a

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->camera:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Camera;

    if-nez v0, :cond_0

    goto/16 :goto_12

    .line 37
    :cond_0
    invoke-virtual/range {p0 .. p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->upload(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;)V

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->facePolicy:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy;

    if-eqz v0, :cond_1

    iget-object v0, v7, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->facePolicy:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy;

    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->camera:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Camera;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Camera;->rotation:[F

    invoke-virtual {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy;->update([F)Z

    :cond_1
    invoke-virtual/range {p0 .. p2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->updateTextureCycles(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;)V

    iget-boolean v0, v7, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->world:Z

    const v1, 0x3c23d70a    # 0.01f

    const/4 v15, 0x4

    const/high16 v14, 0x3f800000    # 1.0f

    if-eqz v0, :cond_2

    iget-object v0, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->camera:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Camera;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Camera;->rotation:[F

    aget v0, v0, v15

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    div-float v0, v14, v0

    goto :goto_0

    :cond_2
    move v0, v14

    :goto_0
    iput v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->billboardVertical:F

    new-instance v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;

    move-object v9, v0

    move-object/from16 v10, p1

    move-object/from16 v11, p2

    move/from16 v12, p4

    move/from16 v13, p5

    move v1, v14

    move/from16 v14, p6

    move v1, v15

    move/from16 v15, p7

    move/from16 v16, p8

    move/from16 v17, p9

    invoke-direct/range {v9 .. v17}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;IIFFFZ)V

    iput-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->lastProjection:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;

    .line 38
    iget v9, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->program:I

    invoke-static {v9}, Landroid/opengl/GLES20;->glUseProgram(I)V

    const v9, 0x84c0

    invoke-static {v9}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    iget v9, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->program:I

    const-string v10, "uTexture"

    invoke-static {v9, v10}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v9

    invoke-static {v9, v2}, Landroid/opengl/GLES20;->glUniform1i(II)V

    iget v9, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->projection:I

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;->matrix:[F

    invoke-static {v9, v3, v2, v10, v2}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    iget v9, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->right:I

    iget v10, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;->rightX:F

    iget v11, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;->rightZ:F

    invoke-static {v9, v10, v11}, Landroid/opengl/GLES20;->glUniform2f(IFF)V

    iget v9, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->bias:I

    const/4 v14, 0x0

    invoke-static {v9, v14}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    .line 39
    move v9, v2

    :goto_1
    if-ge v9, v1, :cond_3

    invoke-static {v9}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    .line 40
    :cond_3
    iput v2, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->nativeTileQuads:I

    invoke-virtual {v8, v7, v6, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->drawTiles(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;Z)V

    iget v9, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->projection:I

    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;->matrix:[F

    invoke-static {v9, v3, v2, v10, v2}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    iget v9, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->foregroundScale:I

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-static {v9, v10}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    .line 41
    move v9, v2

    :goto_2
    iget-object v10, v7, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->groups:[Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Group;

    array-length v10, v10

    if-ge v9, v10, :cond_6

    .line 42
    iget-object v10, v7, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->groups:[Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Group;

    aget-object v10, v10, v9

    .line 43
    iget v11, v10, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Group;->blend:I

    if-ltz v11, :cond_4

    iget v11, v10, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Group;->texture:I

    if-gez v11, :cond_4

    goto :goto_4

    .line 44
    :cond_4
    iget v11, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->pass:I

    iget v10, v10, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Group;->blend:I

    if-gez v10, :cond_5

    move v10, v14

    goto :goto_3

    :cond_5
    const/high16 v10, 0x3f800000    # 1.0f

    :goto_3
    invoke-static {v11, v10}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    invoke-virtual {v8, v7, v9}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->drawGroup(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;I)V

    .line 41
    :goto_4
    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    .line 46
    :cond_6
    const v9, 0x8892

    invoke-static {v9, v2}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    iget v10, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->billboard:I

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-static {v10, v11}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    iget v10, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->vertical:I

    invoke-static {v10, v11}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    iget v10, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->bias:I

    const v12, -0x48d83a54    # -1.0E-5f

    invoke-static {v10, v12}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    iget v10, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->colorScale:I

    invoke-static {v10, v11}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    iget v10, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->pass:I

    invoke-static {v10, v14}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    iget v10, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->rawTexture:I

    invoke-static {v10, v14}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    .line 47
    invoke-interface/range {p3 .. p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_5
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    const/16 v13, 0xde1

    if-eqz v11, :cond_11

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Actor;

    .line 48
    iget-object v9, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Actor;->nativeActor:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;

    iget-boolean v9, v9, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->hidden:Z

    if-eqz v9, :cond_7

    const v9, 0x8892

    goto :goto_5

    .line 49
    :cond_7
    iget-object v9, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Actor;->nativeActor:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;

    iget v9, v9, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->y:I

    int-to-float v9, v9

    iget-object v14, v7, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->bounds:[F

    aget v14, v14, v3

    const v16, 0x453b8000    # 3000.0f

    sub-float v14, v14, v16

    cmpg-float v9, v9, v14

    if-ltz v9, :cond_10

    iget-object v9, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Actor;->nativeActor:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;

    iget v9, v9, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->y:I

    int-to-float v9, v9

    iget-object v14, v7, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->bounds:[F

    aget v14, v14, v1

    add-float v14, v14, v16

    cmpl-float v9, v9, v14

    if-lez v9, :cond_8

    const v9, 0x8892

    const/4 v14, 0x0

    goto :goto_5

    .line 50
    :cond_8
    iget-object v9, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->sprites:Ljava/util/IdentityHashMap;

    iget-object v14, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Actor;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v9, v14}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    if-nez v9, :cond_9

    new-array v9, v3, [I

    invoke-static {v3, v9, v2}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    aget v9, v9, v2

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v14

    invoke-static {v13, v14}, Landroid/opengl/GLES20;->glBindTexture(II)V

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->parameters()V

    iget-object v14, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Actor;->image:Landroid/graphics/Bitmap;

    invoke-static {v13, v2, v14, v2}, Landroid/opengl/GLUtils;->texImage2D(IILandroid/graphics/Bitmap;I)V

    iget-object v14, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->sprites:Ljava/util/IdentityHashMap;

    iget-object v13, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Actor;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v14, v13, v9}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 51
    :cond_9
    iget-object v13, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Actor;->nativeActor:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;

    iget v13, v13, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->x:I

    int-to-float v13, v13

    iget-object v14, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Actor;->nativeActor:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;

    iget v14, v14, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->y:I

    int-to-float v14, v14

    iget-object v12, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Actor;->nativeActor:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;

    iget v12, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->z:I

    int-to-float v12, v12

    .line 52
    iget-object v15, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Actor;->frame:[I

    iget-object v3, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Actor;->nativeActor:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->scaleX:I

    int-to-float v3, v3

    const/high16 v17, 0x45800000    # 4096.0f

    div-float v3, v3, v17

    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Actor;->nativeActor:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->scaleY:I

    int-to-float v2, v2

    div-float v2, v2, v17

    .line 53
    iget-boolean v1, v7, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->world:Z

    const/16 v19, 0x7

    if-eqz v1, :cond_a

    iget-object v1, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Actor;->nativeActor:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->slot:I

    if-nez v1, :cond_a

    iget-object v1, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->camera:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Camera;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Camera;->rotation:[F

    const/16 v17, 0x4

    aget v1, v1, v17

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v4, 0x3c23d70a    # 0.01f

    invoke-static {v4, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    div-float/2addr v2, v1

    aget v4, v15, v19

    int-to-float v4, v4

    mul-float/2addr v4, v2

    iget v5, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;->scale:F

    mul-float/2addr v4, v5

    mul-float/2addr v4, v1

    invoke-static/range {p4 .. p5}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-float v1, v1

    const v5, 0x3cf5c28f    # 0.03f

    mul-float/2addr v1, v5

    const/high16 v5, 0x41c00000    # 24.0f

    invoke-static {v5, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const v5, 0x3a83126f    # 0.001f

    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    div-float/2addr v1, v4

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v4, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    mul-float/2addr v3, v1

    mul-float/2addr v2, v1

    .line 54
    :cond_a
    const/4 v1, 0x4

    aget v4, v15, v1

    int-to-float v4, v4

    mul-float v17, v4, v3

    const/4 v4, 0x5

    aget v4, v15, v4

    int-to-float v4, v4

    mul-float v20, v4, v2

    const/4 v5, 0x6

    aget v4, v15, v5

    int-to-float v4, v4

    mul-float/2addr v4, v3

    add-float v21, v17, v4

    aget v3, v15, v19

    int-to-float v3, v3

    mul-float/2addr v3, v2

    add-float v19, v20, v3

    .line 55
    const/4 v2, 0x0

    aget v3, v15, v2

    int-to-float v2, v3

    iget-object v3, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Actor;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    div-float v22, v2, v3

    const/4 v2, 0x1

    aget v3, v15, v2

    int-to-float v2, v3

    iget-object v3, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Actor;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float v23, v2, v3

    const/4 v2, 0x0

    aget v3, v15, v2

    const/4 v2, 0x2

    aget v4, v15, v2

    add-int/2addr v3, v4

    int-to-float v2, v3

    iget-object v3, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Actor;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    div-float v24, v2, v3

    const/4 v2, 0x1

    aget v3, v15, v2

    const/4 v2, 0x3

    aget v2, v15, v2

    add-int/2addr v3, v2

    int-to-float v2, v3

    iget-object v3, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Actor;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float v25, v2, v3

    .line 56
    iget-object v2, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->actorVertices:Ljava/nio/FloatBuffer;

    invoke-virtual {v2}, Ljava/nio/FloatBuffer;->clear()Ljava/nio/Buffer;

    .line 57
    iget-boolean v2, v7, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->world:Z

    if-nez v2, :cond_e

    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Actor;->nativeActor:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;->viewRotation:[S

    if-eqz v2, :cond_e

    .line 58
    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Actor;->nativeActor:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;

    iget-object v3, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->camera:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Camera;

    invoke-static {v2, v3, v15}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVActorPose;->vertices(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Actor;Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Camera;[I)[F

    move-result-object v2

    .line 59
    new-array v3, v5, [I

    fill-array-data v3, :array_0

    const/4 v4, 0x0

    :goto_6
    if-ge v4, v5, :cond_d

    aget v11, v3, v4

    iget-object v12, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->actorVertices:Ljava/nio/FloatBuffer;

    mul-int/lit8 v13, v11, 0x3

    aget v14, v2, v13

    invoke-virtual {v12, v14}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v12

    add-int/lit8 v14, v13, 0x1

    aget v14, v2, v14

    invoke-virtual {v12, v14}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v12

    const/4 v14, 0x2

    add-int/2addr v13, v14

    aget v13, v2, v13

    invoke-virtual {v12, v13}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v12

    const/4 v13, 0x0

    invoke-virtual {v12, v13}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v12

    invoke-virtual {v12, v13}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v12

    invoke-virtual {v12, v13}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v12

    and-int/lit8 v13, v11, 0x1

    if-nez v13, :cond_b

    move/from16 v13, v22

    goto :goto_7

    :cond_b
    move/from16 v13, v24

    :goto_7
    invoke-virtual {v12, v13}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v12

    and-int/lit8 v11, v11, 0x2

    if-nez v11, :cond_c

    move/from16 v11, v23

    goto :goto_8

    :cond_c
    move/from16 v11, v25

    :goto_8
    invoke-virtual {v12, v11}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v11

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-virtual {v11, v15}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v11

    invoke-virtual {v11, v15}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v11

    invoke-virtual {v11, v15}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    add-int/lit8 v4, v4, 0x1

    goto :goto_6

    .line 60
    :cond_d
    const/high16 v15, 0x3f800000    # 1.0f

    iget v2, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->billboard:I

    const/4 v3, 0x0

    invoke-static {v2, v3}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    iget v2, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->projection:I

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;->nativeViewMatrix:[F

    const/4 v4, 0x1

    const/4 v11, 0x0

    invoke-static {v2, v4, v11, v3, v11}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    .line 61
    move v2, v4

    move v3, v11

    move v11, v15

    move-object v15, v0

    goto :goto_9

    .line 57
    :cond_e
    const/4 v4, 0x1

    const/4 v11, 0x0

    const/high16 v15, 0x3f800000    # 1.0f

    .line 62
    move-object v3, v0

    move-object/from16 v0, p0

    move v2, v1

    move v11, v15

    const v15, 0x3c23d70a    # 0.01f

    move/from16 v1, v17

    const/4 v15, 0x0

    move/from16 v2, v20

    move-object v15, v3

    move v3, v13

    move v4, v14

    move v5, v12

    move/from16 v6, v22

    move/from16 v7, v23

    invoke-virtual/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->vertex(FFFFFFF)V

    move/from16 v1, v21

    move/from16 v6, v24

    invoke-virtual/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->vertex(FFFFFFF)V

    move/from16 v1, v17

    move/from16 v2, v19

    move/from16 v6, v22

    move/from16 v7, v25

    invoke-virtual/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->vertex(FFFFFFF)V

    move/from16 v1, v21

    move/from16 v2, v20

    move/from16 v6, v24

    move/from16 v7, v23

    invoke-virtual/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->vertex(FFFFFFF)V

    move/from16 v2, v19

    move/from16 v7, v25

    invoke-virtual/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->vertex(FFFFFFF)V

    move/from16 v1, v17

    move/from16 v6, v22

    invoke-virtual/range {v0 .. v7}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->vertex(FFFFFFF)V

    .line 63
    iget v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->billboard:I

    invoke-static {v0, v11}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    iget v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->projection:I

    iget-object v1, v15, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;->matrix:[F

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-static {v0, v2, v3, v1, v3}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    .line 64
    :goto_9
    iget-object v0, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->actorVertices:Ljava/nio/FloatBuffer;

    invoke-virtual {v0, v3}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    .line 65
    const/4 v0, 0x0

    :goto_a
    const/4 v1, 0x4

    if-ge v0, v1, :cond_f

    iget-object v3, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->actorVertices:Ljava/nio/FloatBuffer;

    sget-object v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->OFFSETS:[I

    aget v4, v4, v0

    invoke-virtual {v3, v4}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->SIZES:[I

    aget v20, v3, v0

    const/16 v23, 0x2c

    iget-object v3, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->actorVertices:Ljava/nio/FloatBuffer;

    const/16 v21, 0x1406

    const/16 v22, 0x0

    move/from16 v19, v0

    move-object/from16 v24, v3

    invoke-static/range {v19 .. v24}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_a

    :cond_f
    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v3, 0xde1

    invoke-static {v3, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    const/4 v0, 0x6

    const/4 v3, 0x0

    invoke-static {v1, v3, v0}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    .line 66
    move-object/from16 v7, p1

    move-object/from16 v6, p2

    move/from16 v5, p4

    move/from16 v4, p5

    move-object v0, v15

    const v9, 0x8892

    const/4 v14, 0x0

    move/from16 v26, v3

    move v3, v2

    move/from16 v2, v26

    goto/16 :goto_5

    .line 49
    :cond_10
    move-object v15, v0

    const/high16 v11, 0x3f800000    # 1.0f

    move/from16 v26, v3

    move v3, v2

    move/from16 v2, v26

    move-object/from16 v7, p1

    move-object/from16 v6, p2

    move/from16 v5, p4

    move/from16 v4, p5

    const v9, 0x8892

    const/4 v14, 0x0

    move/from16 v26, v3

    move v3, v2

    move/from16 v2, v26

    goto/16 :goto_5

    .line 67
    :cond_11
    move-object v15, v0

    const/high16 v11, 0x3f800000    # 1.0f

    move/from16 v26, v3

    move v3, v2

    move/from16 v2, v26

    iput v3, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->nativeEffectQuads:I

    move-object/from16 v0, p1

    move-object/from16 v4, p2

    invoke-virtual {v8, v0, v4, v15, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->drawEffects(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;Z)V

    iget v5, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->projection:I

    iget-object v6, v15, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;->matrix:[F

    invoke-static {v5, v2, v3, v6, v3}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    .line 69
    iget v5, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->bias:I

    const/4 v6, 0x0

    invoke-static {v5, v6}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    invoke-static {v3}, Landroid/opengl/GLES20;->glDepthMask(Z)V

    invoke-static/range {v18 .. v18}, Landroid/opengl/GLES20;->glEnable(I)V

    .line 70
    const/high16 v14, 0x3f000000    # 0.5f

    invoke-static {v14, v14, v14, v14}, Landroid/opengl/GLES20;->glBlendColor(FFFF)V

    .line 71
    const/4 v3, 0x0

    :goto_b
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->groups:[Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Group;

    array-length v5, v5

    const v6, 0x8006

    if-ge v3, v5, :cond_18

    .line 72
    iget-object v5, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->groups:[Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Group;

    aget-object v5, v5, v3

    iget v7, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Group;->blend:I

    if-gez v7, :cond_12

    const/4 v7, 0x3

    const/4 v9, 0x2

    goto :goto_10

    .line 73
    :cond_12
    iget v7, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->pass:I

    iget v9, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Group;->texture:I

    if-gez v9, :cond_13

    const/high16 v9, 0x40400000    # 3.0f

    goto :goto_c

    :cond_13
    const/high16 v9, 0x40000000    # 2.0f

    :goto_c
    invoke-static {v7, v9}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    .line 74
    iget v7, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Group;->blend:I

    const/4 v9, 0x2

    if-ne v7, v9, :cond_14

    const v7, 0x800b

    goto :goto_d

    :cond_14
    move v7, v6

    :goto_d
    invoke-static {v7, v6}, Landroid/opengl/GLES20;->glBlendEquationSeparate(II)V

    .line 75
    iget v6, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Group;->blend:I

    if-nez v6, :cond_15

    const v6, 0x8001

    goto :goto_e

    :cond_15
    move v6, v2

    :goto_e
    const/4 v7, 0x0

    invoke-static {v2, v6, v7, v2}, Landroid/opengl/GLES20;->glBlendFuncSeparate(IIII)V

    .line 76
    iget v6, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->foregroundScale:I

    iget v7, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Group;->blend:I

    if-nez v7, :cond_16

    move v5, v14

    const/4 v7, 0x3

    goto :goto_f

    :cond_16
    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Group;->blend:I

    const/4 v7, 0x3

    if-ne v5, v7, :cond_17

    const/high16 v5, 0x3e800000    # 0.25f

    goto :goto_f

    :cond_17
    move v5, v11

    :goto_f
    invoke-static {v6, v5}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    .line 77
    invoke-virtual {v8, v0, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->drawGroup(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;I)V

    .line 71
    :goto_10
    add-int/lit8 v3, v3, 0x1

    goto :goto_b

    .line 79
    :cond_18
    invoke-virtual {v8, v0, v4, v15, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->drawEffects(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;Z)V

    invoke-virtual {v8, v0, v4, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->drawTiles(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;Z)V

    .line 80
    invoke-static/range {v18 .. v18}, Landroid/opengl/GLES20;->glDisable(I)V

    invoke-static {v6}, Landroid/opengl/GLES20;->glBlendEquation(I)V

    invoke-static {v2}, Landroid/opengl/GLES20;->glDepthMask(Z)V

    const v0, 0x8892

    const/4 v2, 0x0

    invoke-static {v0, v2}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    .line 81
    move v0, v2

    :goto_11
    if-ge v0, v1, :cond_19

    invoke-static {v0}, Landroid/opengl/GLES20;->glDisableVertexAttribArray(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_11

    :cond_19
    const/16 v0, 0xde1

    invoke-static {v0, v2}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 82
    return-void

    .line 36
    :cond_1a
    :goto_12
    return-void

    :array_0
    .array-data 4
        0x0
        0x1
        0x2
        0x1
        0x3
        0x2
    .end array-data
.end method

.method drawEffects(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;Z)V
    .locals 27

    .line 94
    move-object/from16 v1, p0

    move-object/from16 v0, p2

    move-object/from16 v2, p1

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->effects:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Source;

    if-eqz v2, :cond_17

    iget-wide v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->effectSource:J

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-eqz v3, :cond_17

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->effects:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    goto/16 :goto_e

    .line 95
    :cond_0
    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->projection:I

    move-object/from16 v4, p3

    iget-object v4, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter$Projection;->nativeViewMatrix:[F

    const/4 v7, 0x1

    const/4 v8, 0x0

    invoke-static {v3, v7, v8, v4, v8}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->billboard:I

    const/4 v4, 0x0

    invoke-static {v3, v4}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->vertical:I

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-static {v3, v9}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->bias:I

    invoke-static {v3, v4}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->rawTexture:I

    invoke-static {v3, v4}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->colorScale:I

    invoke-static {v3, v9}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    const v3, 0x8892

    invoke-static {v3, v8}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    xor-int/lit8 v3, p4, 0x1

    invoke-static {v3}, Landroid/opengl/GLES20;->glDepthMask(Z)V

    const/16 v3, 0xbe2

    if-eqz p4, :cond_1

    invoke-static {v3}, Landroid/opengl/GLES20;->glEnable(I)V

    goto :goto_0

    :cond_1
    invoke-static {v3}, Landroid/opengl/GLES20;->glDisable(I)V

    .line 96
    :goto_0
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->effects:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_16

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;

    iget-wide v11, v10, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;->header:J

    iget-wide v13, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->effectSource:J

    sub-long/2addr v11, v13

    cmp-long v13, v11, v5

    if-ltz v13, :cond_15

    const-wide/32 v13, 0x200000

    cmp-long v13, v11, v13

    if-lez v13, :cond_2

    goto :goto_1

    :cond_2
    iget-object v13, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Source;->definitions:Ljava/util/Map;

    long-to-int v11, v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v13, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Definition;

    if-eqz v11, :cond_15

    iget v12, v10, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;->phase:I

    iget-object v13, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Definition;->frames:[Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Frame;

    array-length v13, v13

    if-ge v12, v13, :cond_15

    iget-wide v12, v10, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;->frameTable:J

    iget-wide v14, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->effectSource:J

    iget v5, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Definition;->table:I

    int-to-long v5, v5

    add-long/2addr v14, v5

    cmp-long v5, v12, v14

    if-eqz v5, :cond_3

    goto/16 :goto_d

    .line 97
    :cond_3
    iget-object v5, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Definition;->frames:[Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Frame;

    iget v6, v10, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;->phase:I

    aget-object v5, v5, v6

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->effectTextures:Ljava/util/Map;

    iget-object v12, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Definition;->texture:Ljava/lang/String;

    invoke-interface {v6, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    const/16 v12, 0xde1

    if-nez v6, :cond_5

    iget-object v6, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Source;->textures:Ljava/util/Map;

    iget-object v13, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Definition;->texture:Ljava/lang/String;

    invoke-interface {v6, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/graphics/Bitmap;

    if-nez v6, :cond_4

    const-wide/16 v5, 0x0

    goto :goto_1

    :cond_4
    new-array v13, v7, [I

    invoke-static {v7, v13, v8}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    aget v13, v13, v8

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/Integer;->intValue()I

    move-result v14

    invoke-static {v12, v14}, Landroid/opengl/GLES20;->glBindTexture(II)V

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->parameters()V

    invoke-static {v12, v8, v6, v8}, Landroid/opengl/GLUtils;->texImage2D(IILandroid/graphics/Bitmap;I)V

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->effectTextures:Ljava/util/Map;

    iget-object v14, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Definition;->texture:Ljava/lang/String;

    invoke-interface {v6, v14, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v6, v13

    :cond_5
    iget-object v13, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Source;->textures:Ljava/util/Map;

    iget-object v11, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Definition;->texture:Ljava/lang/String;

    invoke-interface {v13, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    move-object/from16 v18, v11

    check-cast v18, Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-static {v12, v6}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 98
    move v6, v8

    :goto_2
    iget-object v11, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Frame;->quads:[B

    array-length v11, v11

    if-ge v6, v11, :cond_14

    iget-object v11, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Frame;->quads:[B

    add-int/lit8 v12, v6, 0x6

    invoke-static {v11, v12}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;->half([BI)I

    move-result v11

    and-int/lit16 v12, v11, 0x2000

    if-eqz v12, :cond_6

    move v12, v7

    goto :goto_3

    :cond_6
    move v12, v8

    :goto_3
    if-eqz p4, :cond_7

    if-nez v12, :cond_7

    move v12, v9

    goto/16 :goto_c

    :cond_7
    ushr-int/lit8 v11, v11, 0xe

    .line 99
    iget v13, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->pass:I

    if-eqz p4, :cond_8

    const/high16 v12, 0x40000000    # 2.0f

    goto :goto_4

    :cond_8
    if-eqz v12, :cond_9

    move v12, v9

    goto :goto_4

    :cond_9
    move v12, v4

    :goto_4
    invoke-static {v13, v12}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    iget v12, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->foregroundScale:I

    if-eqz p4, :cond_b

    if-nez v11, :cond_a

    const/high16 v13, 0x3f000000    # 0.5f

    goto :goto_5

    :cond_a
    const/4 v13, 0x3

    if-ne v11, v13, :cond_b

    const/high16 v13, 0x3e800000    # 0.25f

    goto :goto_5

    :cond_b
    move v13, v9

    :goto_5
    invoke-static {v12, v13}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    .line 100
    if-eqz p4, :cond_e

    const v12, 0x8006

    const/4 v13, 0x2

    if-ne v11, v13, :cond_c

    const v13, 0x800b

    goto :goto_6

    :cond_c
    move v13, v12

    :goto_6
    invoke-static {v13, v12}, Landroid/opengl/GLES20;->glBlendEquationSeparate(II)V

    if-nez v11, :cond_d

    const v11, 0x8001

    goto :goto_7

    :cond_d
    move v11, v7

    :goto_7
    invoke-static {v7, v11, v8, v7}, Landroid/opengl/GLES20;->glBlendFuncSeparate(IIII)V

    .line 101
    :cond_e
    :try_start_0
    iget-object v11, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Frame;->quads:[B

    iget v12, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Frame;->x:I

    iget v13, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Frame;->y:I

    iget v14, v10, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;->inset:I

    invoke-static {v11, v6, v12, v13, v14}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;->quad([BIIII)[I

    move-result-object v19

    iget-object v12, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Frame;->quads:[B

    iget v14, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Frame;->x:I

    iget v15, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Frame;->y:I

    iget v13, v10, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;->inset:I

    iget-object v11, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Source;->trig:[B

    move-object/from16 v17, v11

    move-object v11, v10

    move/from16 v16, v13

    move v13, v6

    invoke-virtual/range {v11 .. v17}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectFrame;->vertices([BIIII[B)[F

    move-result-object v11

    const/4 v12, 0x6

    aget v13, v19, v12

    int-to-float v13, v13

    invoke-virtual/range {v18 .. v18}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v14

    int-to-float v14, v14

    div-float/2addr v13, v14

    const/4 v14, 0x7

    aget v14, v19, v14

    int-to-float v14, v14

    invoke-virtual/range {v18 .. v18}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v15

    int-to-float v15, v15

    div-float/2addr v14, v15

    const/16 v15, 0x8

    aget v15, v19, v15

    int-to-float v15, v15

    invoke-virtual/range {v18 .. v18}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    int-to-float v7, v7

    div-float/2addr v15, v7

    const/16 v7, 0x9

    aget v7, v19, v7

    int-to-float v7, v7

    invoke-virtual/range {v18 .. v18}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    int-to-float v8, v8

    div-float/2addr v7, v8

    iget-object v8, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->actorVertices:Ljava/nio/FloatBuffer;

    invoke-virtual {v8}, Ljava/nio/FloatBuffer;->clear()Ljava/nio/Buffer;

    new-array v8, v12, [I

    fill-array-data v8, :array_0

    const/4 v9, 0x0

    :goto_8
    if-ge v9, v12, :cond_11

    aget v17, v8, v9

    iget-object v12, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->actorVertices:Ljava/nio/FloatBuffer;

    mul-int/lit8 v20, v17, 0x3

    aget v4, v11, v20

    invoke-virtual {v12, v4}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v4

    add-int/lit8 v12, v20, 0x1

    aget v12, v11, v12

    invoke-virtual {v4, v12}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v4

    add-int/lit8 v20, v20, 0x2

    aget v12, v11, v20

    invoke-virtual {v4, v12}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v4

    const/4 v12, 0x0

    invoke-virtual {v4, v12}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v4

    invoke-virtual {v4, v12}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v4

    invoke-virtual {v4, v12}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v4

    and-int/lit8 v20, v17, 0x1

    if-nez v20, :cond_f

    move v12, v13

    goto :goto_9

    :cond_f
    move v12, v15

    :goto_9
    invoke-virtual {v4, v12}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v4

    and-int/lit8 v12, v17, 0x2

    if-nez v12, :cond_10

    move v12, v14

    goto :goto_a

    :cond_10
    move v12, v7

    :goto_a
    invoke-virtual {v4, v12}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v4

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-virtual {v4, v12}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v4

    invoke-virtual {v4, v12}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v4

    invoke-virtual {v4, v12}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    add-int/lit8 v9, v9, 0x1

    const/4 v4, 0x0

    const/4 v12, 0x6

    goto :goto_8

    :cond_11
    const/high16 v12, 0x3f800000    # 1.0f

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->actorVertices:Ljava/nio/FloatBuffer;

    const/4 v7, 0x0

    invoke-virtual {v4, v7}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    const/4 v7, 0x0

    :goto_b
    const/4 v4, 0x4

    if-ge v7, v4, :cond_12

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->actorVertices:Ljava/nio/FloatBuffer;

    sget-object v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->OFFSETS:[I

    aget v8, v8, v7

    invoke-virtual {v4, v8}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    sget-object v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->SIZES:[I

    aget v22, v4, v7

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->actorVertices:Ljava/nio/FloatBuffer;

    const/16 v23, 0x1406

    const/16 v24, 0x0

    const/16 v25, 0x2c

    move/from16 v21, v7

    move-object/from16 v26, v4

    invoke-static/range {v21 .. v26}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_b

    :cond_12
    const/4 v7, 0x6

    const/4 v8, 0x0

    invoke-static {v4, v8, v7}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    if-nez p4, :cond_13

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->nativeEffectQuads:I

    const/4 v7, 0x1

    add-int/2addr v4, v7

    iput v4, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->nativeEffectQuads:I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_c

    :cond_13
    const/4 v7, 0x1

    .line 98
    :goto_c
    add-int/lit8 v6, v6, 0xc

    move v9, v12

    const/4 v4, 0x0

    goto/16 :goto_2

    .line 101
    :catch_0
    move-exception v0

    new-instance v2, Ljava/lang/IllegalStateException;

    invoke-direct {v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v2

    .line 103
    :cond_14
    move v12, v9

    const/4 v4, 0x0

    const-wide/16 v5, 0x0

    goto/16 :goto_1

    .line 96
    :cond_15
    move v12, v9

    const/4 v4, 0x0

    :goto_d
    const-wide/16 v5, 0x0

    goto/16 :goto_1

    .line 104
    :cond_16
    return-void

    .line 94
    :cond_17
    :goto_e
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x1
        0x2
        0x1
        0x3
        0x2
    .end array-data
.end method

.method drawGroup(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;I)V
    .locals 17

    .line 106
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->groups:[Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Group;

    aget-object v2, v2, p2

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->buffers:[I

    aget v3, v3, p2

    const v4, 0x8892

    invoke-static {v4, v3}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    .line 107
    const/16 v9, 0x2c

    const/4 v10, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x3

    const/16 v7, 0x1406

    const/4 v8, 0x0

    invoke-static/range {v5 .. v10}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZII)V

    const/16 v15, 0x2c

    const/16 v16, 0xc

    const/4 v11, 0x1

    const/4 v12, 0x3

    const/16 v13, 0x1406

    const/4 v14, 0x0

    invoke-static/range {v11 .. v16}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZII)V

    const/16 v7, 0x2c

    const/16 v8, 0x18

    const/4 v3, 0x2

    const/4 v4, 0x2

    const/16 v5, 0x1406

    const/4 v6, 0x0

    invoke-static/range {v3 .. v8}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZII)V

    const/16 v13, 0x2c

    const/16 v14, 0x20

    const/4 v9, 0x3

    const/4 v10, 0x3

    const/16 v11, 0x1406

    const/4 v12, 0x0

    invoke-static/range {v9 .. v14}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZII)V

    .line 108
    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->billboard:I

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Group;->billboard:I

    int-to-float v4, v4

    invoke-static {v3, v4}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->vertical:I

    iget v4, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->billboardVertical:F

    invoke-static {v3, v4}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->rawTexture:I

    iget-boolean v4, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Group;->rawTexture:Z

    const/high16 v5, 0x3f800000    # 1.0f

    if-eqz v4, :cond_0

    move v4, v5

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    :goto_0
    invoke-static {v3, v4}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->colorScale:I

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Group;->texture:I

    if-gez v4, :cond_1

    const v5, 0x3f008081

    :cond_1
    invoke-static {v3, v5}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    .line 109
    iget v3, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Group;->texture:I

    if-gez v3, :cond_2

    iget v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->white:I

    goto :goto_1

    :cond_2
    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->textures:[I

    iget v4, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Group;->texture:I

    aget v3, v3, v4

    :goto_1
    const/16 v4, 0xde1

    invoke-static {v4, v3}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 110
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->facePolicy:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy;

    const/4 v4, 0x4

    const/4 v5, 0x0

    if-nez v3, :cond_3

    iget v1, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Group;->count:I

    invoke-static {v4, v5, v1}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    return-void

    .line 111
    :cond_3
    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->facePolicy:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy;

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy;->groups:[Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Plan;

    aget-object v1, v1, p2

    const v2, 0x8893

    invoke-static {v2, v5}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    .line 112
    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Plan;->chunks:[Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Chunk;

    array-length v2, v1

    move v3, v5

    :goto_2
    if-ge v3, v2, :cond_6

    aget-object v6, v1, v3

    iget-object v7, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Chunk;->indices:Ljava/nio/ShortBuffer;

    invoke-virtual {v7}, Ljava/nio/ShortBuffer;->remaining()I

    move-result v7

    if-nez v7, :cond_4

    goto :goto_4

    :cond_4
    iget v8, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Chunk;->first:I

    mul-int/lit8 v8, v8, 0x2c

    .line 113
    move v15, v5

    :goto_3
    if-ge v15, v4, :cond_5

    sget-object v9, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->SIZES:[I

    aget v10, v9, v15

    sget-object v9, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->OFFSETS:[I

    aget v9, v9, v15

    mul-int/2addr v9, v4

    add-int v14, v8, v9

    const/16 v11, 0x1406

    const/4 v12, 0x0

    const/16 v13, 0x2c

    move v9, v15

    invoke-static/range {v9 .. v14}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZII)V

    add-int/lit8 v15, v15, 0x1

    goto :goto_3

    .line 114
    :cond_5
    const/16 v8, 0x1403

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVFacePolicy$Chunk;->indices:Ljava/nio/ShortBuffer;

    invoke-static {v4, v7, v8, v6}, Landroid/opengl/GLES20;->glDrawElements(IIILjava/nio/Buffer;)V

    .line 112
    :goto_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 116
    :cond_6
    return-void
.end method

.method drawTiles(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;Z)V
    .locals 22

    .line 84
    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p2

    iget-object v3, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->tiles:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets$Source;

    if-eqz v3, :cond_16

    iget-object v3, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->tiles:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    goto/16 :goto_f

    :cond_0
    const/16 v3, 0x10

    new-array v3, v3, [F

    fill-array-data v3, :array_0

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->projection:I

    const/4 v5, 0x1

    const/4 v6, 0x0

    invoke-static {v4, v5, v6, v3, v6}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->billboard:I

    const/4 v4, 0x0

    invoke-static {v3, v4}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->bias:I

    invoke-static {v3, v4}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->colorScale:I

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static {v3, v7}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->rawTexture:I

    invoke-static {v3, v7}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->foregroundScale:I

    invoke-static {v3, v7}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    const/16 v3, 0xb71

    invoke-static {v3}, Landroid/opengl/GLES20;->glDisable(I)V

    invoke-static {v6}, Landroid/opengl/GLES20;->glDepthMask(Z)V

    const/16 v8, 0xbe2

    invoke-static {v8}, Landroid/opengl/GLES20;->glDisable(I)V

    const v9, 0x8892

    invoke-static {v9, v6}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    .line 85
    iget-object v9, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->tiles:Ljava/util/List;

    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_0
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_15

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;

    iget v12, v10, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->foreground:I

    if-eqz v12, :cond_1

    move v12, v5

    goto :goto_1

    :cond_1
    move v12, v6

    :goto_1
    move/from16 v13, p3

    if-eq v12, v13, :cond_2

    :goto_2
    goto :goto_0

    :cond_2
    iget-object v12, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->tiles:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets$Source;

    iget-object v12, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets$Source;->definitions:Ljava/util/Map;

    iget v14, v10, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->instance:I

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-interface {v12, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets$Definition;

    if-eqz v12, :cond_14

    invoke-virtual {v12, v10}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets$Definition;->matches(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;)Z

    move-result v14

    if-nez v14, :cond_3

    goto :goto_2

    :cond_3
    iget-object v14, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->tiles:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets$Source;

    iget-object v14, v14, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets$Source;->textures:Ljava/util/Map;

    iget-object v15, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets$Definition;->texture:Ljava/lang/String;

    invoke-interface {v14, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Landroid/graphics/Bitmap;

    if-eqz v14, :cond_13

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "tile"

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v15, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets$Definition;->texture:Ljava/lang/String;

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v15, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->effectTextures:Ljava/util/Map;

    invoke-interface {v15, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/Integer;

    const/16 v11, 0xde1

    if-nez v15, :cond_4

    new-array v15, v5, [I

    invoke-static {v5, v15, v6}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    aget v15, v15, v6

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-static {v11, v5}, Landroid/opengl/GLES20;->glBindTexture(II)V

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->parameters()V

    invoke-static {v11, v6, v14, v6}, Landroid/opengl/GLUtils;->texImage2D(IILandroid/graphics/Bitmap;I)V

    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->effectTextures:Ljava/util/Map;

    invoke-interface {v5, v3, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4
    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-static {v11, v3}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 86
    :try_start_0
    iget v3, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets$Definition;->tilePixels:I

    iget-object v5, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->camera:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Camera;

    iget v5, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Camera;->projection:I

    invoke-virtual {v10, v3, v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->quads(II)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_12

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame$Quad;

    iget v11, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame$Quad;->column:I

    iget v15, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame$Quad;->row:I

    invoke-virtual {v12, v11, v15}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets$Definition;->cell(II)I

    move-result v11

    iget-object v15, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets$Definition;->blank:[Z

    aget-boolean v15, v15, v11

    if-eqz v15, :cond_5

    goto :goto_3

    :cond_5
    iget v15, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets$Definition;->columns:I

    rem-int v15, v11, v15

    iget v8, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets$Definition;->tilePixels:I

    mul-int/2addr v15, v8

    int-to-float v8, v15

    invoke-virtual {v14}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v15

    int-to-float v15, v15

    div-float/2addr v8, v15

    iget v15, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets$Definition;->columns:I

    div-int v15, v11, v15

    iget v6, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets$Definition;->tilePixels:I

    mul-int/2addr v15, v6

    int-to-float v6, v15

    invoke-virtual {v14}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v15

    int-to-float v15, v15

    div-float/2addr v6, v15

    iget v15, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets$Definition;->tilePixels:I

    int-to-float v15, v15

    invoke-virtual {v14}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v15, v4

    add-float/2addr v15, v8

    iget v4, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets$Definition;->tilePixels:I

    int-to-float v4, v4

    invoke-virtual {v14}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    int-to-float v7, v7

    div-float/2addr v4, v7

    add-float/2addr v4, v6

    iget-object v7, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->actorVertices:Ljava/nio/FloatBuffer;

    invoke-virtual {v7}, Ljava/nio/FloatBuffer;->clear()Ljava/nio/Buffer;

    const/4 v7, 0x6

    new-array v0, v7, [I

    fill-array-data v0, :array_1

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v7, :cond_9

    aget v17, v0, v2

    and-int/lit8 v18, v17, 0x2

    if-nez v18, :cond_6

    const/16 v18, 0x1

    goto :goto_5

    :cond_6
    const/16 v18, 0x0

    :goto_5
    iget-boolean v7, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame$Quad;->flipY:Z

    xor-int v7, v18, v7

    if-eqz v7, :cond_7

    move v7, v6

    goto :goto_6

    :cond_7
    move v7, v4

    :goto_6
    move-object/from16 v18, v0

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->actorVertices:Ljava/nio/FloatBuffer;

    move-object/from16 v19, v3

    iget-object v3, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame$Quad;->points:[F

    mul-int/lit8 v20, v17, 0x2

    aget v3, v3, v20

    const/high16 v21, 0x43000000    # 128.0f

    div-float v3, v3, v21

    const/high16 v16, 0x3f800000    # 1.0f

    sub-float v3, v3, v16

    invoke-virtual {v0, v3}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v0

    iget-object v3, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame$Quad;->points:[F

    add-int/lit8 v20, v20, 0x1

    aget v3, v3, v20

    const/high16 v20, 0x42e00000    # 112.0f

    div-float v3, v3, v20

    const/high16 v16, 0x3f800000    # 1.0f

    sub-float v3, v16, v3

    invoke-virtual {v0, v3}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v0

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v0

    and-int/lit8 v3, v17, 0x1

    if-nez v3, :cond_8

    move v3, v8

    goto :goto_7

    :cond_8
    move v3, v15

    :goto_7
    invoke-virtual {v0, v3}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v0

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v0, v3}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    add-int/lit8 v2, v2, 0x1

    move-object/from16 v0, v18

    move-object/from16 v3, v19

    const/4 v7, 0x6

    goto :goto_4

    :cond_9
    move-object/from16 v19, v3

    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->actorVertices:Ljava/nio/FloatBuffer;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    const/4 v0, 0x0

    :goto_8
    const/4 v2, 0x4

    if-ge v0, v2, :cond_a

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->actorVertices:Ljava/nio/FloatBuffer;

    sget-object v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->OFFSETS:[I

    aget v3, v3, v0

    invoke-virtual {v2, v3}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    sget-object v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->SIZES:[I

    aget v4, v2, v0

    iget-object v8, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->actorVertices:Ljava/nio/FloatBuffer;

    const/16 v5, 0x1406

    const/4 v6, 0x0

    const/16 v7, 0x2c

    move v3, v0

    invoke-static/range {v3 .. v8}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZILjava/nio/Buffer;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    :cond_a
    iget v0, v10, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileFrame;->flags:I

    const/4 v3, 0x2

    and-int/2addr v0, v3

    if-eqz v0, :cond_b

    const/4 v0, 0x1

    goto :goto_9

    :cond_b
    const/4 v0, 0x0

    :goto_9
    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->pass:I

    if-eqz v0, :cond_c

    const/high16 v5, 0x3f800000    # 1.0f

    goto :goto_a

    :cond_c
    const/4 v5, 0x0

    :goto_a
    invoke-static {v4, v5}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    const/4 v4, 0x6

    const/4 v5, 0x0

    invoke-static {v2, v5, v4}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    if-eqz v0, :cond_11

    iget-object v0, v12, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTileAssets$Definition;->blend:[I

    aget v0, v0, v11

    const/16 v4, 0xbe2

    invoke-static {v4}, Landroid/opengl/GLES20;->glEnable(I)V

    const/high16 v4, 0x3f000000    # 0.5f

    invoke-static {v4, v4, v4, v4}, Landroid/opengl/GLES20;->glBlendColor(FFFF)V

    iget v5, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->pass:I

    const/high16 v6, 0x40000000    # 2.0f

    invoke-static {v5, v6}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    iget v5, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->foregroundScale:I

    if-nez v0, :cond_d

    goto :goto_b

    :cond_d
    const/4 v4, 0x3

    if-ne v0, v4, :cond_e

    const/high16 v4, 0x3e800000    # 0.25f

    goto :goto_b

    :cond_e
    const/high16 v4, 0x3f800000    # 1.0f

    :goto_b
    invoke-static {v5, v4}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    if-ne v0, v3, :cond_f

    const v3, 0x800b

    goto :goto_c

    :cond_f
    const v3, 0x8006

    :goto_c
    const v4, 0x8006

    invoke-static {v3, v4}, Landroid/opengl/GLES20;->glBlendEquationSeparate(II)V

    if-nez v0, :cond_10

    const v0, 0x8001

    goto :goto_d

    :cond_10
    const/4 v0, 0x1

    :goto_d
    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-static {v3, v0, v4, v3}, Landroid/opengl/GLES20;->glBlendFuncSeparate(IIII)V

    const/4 v0, 0x6

    invoke-static {v2, v4, v0}, Landroid/opengl/GLES20;->glDrawArrays(III)V

    const/16 v0, 0xbe2

    invoke-static {v0}, Landroid/opengl/GLES20;->glDisable(I)V

    iget v0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->foregroundScale:I

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v0, v2}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    goto :goto_e

    :cond_11
    const/4 v4, 0x0

    :goto_e
    iget v0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->nativeTileQuads:I

    const/4 v2, 0x1

    add-int/2addr v0, v2

    iput v0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->nativeTileQuads:I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-object/from16 v0, p1

    move-object/from16 v2, p2

    move v6, v4

    move-object/from16 v3, v19

    const/4 v4, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    const/16 v8, 0xbe2

    goto/16 :goto_3

    .line 87
    :cond_12
    move v4, v6

    .line 88
    move-object/from16 v0, p1

    move-object/from16 v2, p2

    move v6, v4

    const/16 v3, 0xb71

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/high16 v7, 0x3f800000    # 1.0f

    const/16 v8, 0xbe2

    goto/16 :goto_0

    .line 87
    :catch_0
    move-exception v0

    new-instance v2, Ljava/lang/IllegalStateException;

    invoke-direct {v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v2

    .line 85
    :cond_13
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Native tile atlas missing"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_14
    move v4, v6

    move-object/from16 v0, p1

    move-object/from16 v2, p2

    const/16 v3, 0xb71

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/high16 v7, 0x3f800000    # 1.0f

    const/16 v8, 0xbe2

    goto/16 :goto_0

    .line 88
    :cond_15
    const/16 v0, 0xb71

    invoke-static {v0}, Landroid/opengl/GLES20;->glEnable(I)V

    const/4 v0, 0x1

    invoke-static {v0}, Landroid/opengl/GLES20;->glDepthMask(Z)V

    const/16 v0, 0xbe2

    invoke-static {v0}, Landroid/opengl/GLES20;->glDisable(I)V

    const v0, 0x8006

    invoke-static {v0}, Landroid/opengl/GLES20;->glBlendEquation(I)V

    iget v0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->rawTexture:I

    const/4 v2, 0x0

    invoke-static {v0, v2}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    iget v0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->foregroundScale:I

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v0, v2}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    .line 89
    return-void

    .line 84
    :cond_16
    :goto_f
    return-void

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
        0x0
        0x0
        0x0
        0x0
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x1
        0x2
        0x1
        0x3
        0x2
    .end array-data
.end method

.method initialize()V
    .locals 8

    .line 20
    const v0, 0x8b31

    const-string v1, "attribute vec3 aPosition;attribute vec3 aAnchor;attribute vec2 aUV;attribute vec3 aColor;uniform mat4 uProjection;uniform vec2 uRight;uniform float uBillboard;uniform float uVertical;uniform float uBias;varying vec2 vUV;varying vec3 vColor;void main(){vec3 p=aPosition;if(uBillboard>0.5)p=aAnchor+vec3(aPosition.x*uRight.x-aPosition.z*uRight.y,aPosition.y*(abs(aPosition.z)<0.001?uVertical:1.0),aPosition.x*uRight.y+aPosition.z*uRight.x);gl_Position=uProjection*vec4(p,1.0);gl_Position.z+=uBias;vUV=aUV;vColor=aColor;}"

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->shader(ILjava/lang/String;)I

    move-result v0

    const v1, 0x8b30

    const-string v2, "precision highp float;uniform sampler2D uTexture;uniform float uColorScale;uniform float uPass;uniform float uRawTexture;uniform float uForegroundScale;varying vec2 vUV;varying vec3 vColor;void main(){vec4 c=texture2D(uTexture,fract(vUV));if(c.a<0.001)discard;if(uPass>0.5&&uPass<1.5&&c.a<0.75)discard;if(uPass>1.5&&uPass<2.5&&c.a>0.75)discard;vec3 color=c.rgb*(uRawTexture>0.5?vec3(1.0):vColor*uColorScale);gl_FragColor=vec4(color*uForegroundScale,1.0);}"

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->shader(ILjava/lang/String;)I

    move-result v1

    invoke-static {}, Landroid/opengl/GLES20;->glCreateProgram()I

    move-result v2

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->program:I

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->program:I

    invoke-static {v2, v0}, Landroid/opengl/GLES20;->glAttachShader(II)V

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->program:I

    invoke-static {v2, v1}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 21
    const-string v2, "aUV"

    const-string v3, "aColor"

    const-string v4, "aPosition"

    const-string v5, "aAnchor"

    filled-new-array {v4, v5, v2, v3}, [Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    const/4 v5, 0x4

    if-ge v4, v5, :cond_0

    iget v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->program:I

    aget-object v6, v2, v4

    invoke-static {v5, v4, v6}, Landroid/opengl/GLES20;->glBindAttribLocation(IILjava/lang/String;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->program:I

    invoke-static {v2}, Landroid/opengl/GLES20;->glLinkProgram(I)V

    const/4 v2, 0x1

    new-array v4, v2, [I

    iget v6, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->program:I

    const v7, 0x8b82

    invoke-static {v6, v7, v4, v3}, Landroid/opengl/GLES20;->glGetProgramiv(II[II)V

    aget v4, v4, v3

    if-eqz v4, :cond_1

    .line 22
    invoke-static {v0}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    invoke-static {v1}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->program:I

    const-string v1, "uProjection"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->projection:I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->program:I

    const-string v1, "uRight"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->right:I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->program:I

    const-string v1, "uBillboard"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->billboard:I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->program:I

    const-string v1, "uVertical"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->vertical:I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->program:I

    const-string v1, "uBias"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->bias:I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->program:I

    const-string v1, "uColorScale"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->colorScale:I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->program:I

    const-string v1, "uPass"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->pass:I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->program:I

    const-string v1, "uRawTexture"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->rawTexture:I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->program:I

    const-string v1, "uForegroundScale"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->foregroundScale:I

    .line 23
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->loaded:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->buffers:[I

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->textures:[I

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->sprites:Ljava/util/IdentityHashMap;

    invoke-virtual {v0}, Ljava/util/IdentityHashMap;->clear()V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->effectTextures:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    invoke-static {v5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->direct(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    new-array v1, v5, [B

    fill-array-data v1, :array_0

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    invoke-static {v2, v2, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->texture(IILjava/nio/Buffer;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->white:I

    .line 24
    const/16 v0, 0xb44

    invoke-static {v0}, Landroid/opengl/GLES20;->glDisable(I)V

    const/16 v0, 0xb71

    invoke-static {v0}, Landroid/opengl/GLES20;->glEnable(I)V

    const/16 v0, 0x203

    invoke-static {v0}, Landroid/opengl/GLES20;->glDepthFunc(I)V

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    invoke-static {v1, v1, v1, v0}, Landroid/opengl/GLES20;->glClearColor(FFFF)V

    .line 25
    return-void

    .line 21
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->program:I

    invoke-static {v1}, Landroid/opengl/GLES20;->glGetProgramInfoLog(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :array_0
    .array-data 1
        -0x1t
        -0x1t
        -0x1t
        -0x1t
    .end array-data
.end method

.method updateTextureCycles(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;)V
    .locals 12

    .line 91
    const/4 v0, 0x0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->nativeTextureUpdates:I

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->textureCycles:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles;

    if-eqz v0, :cond_5

    iget-wide v0, p2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->textureSource:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    goto/16 :goto_2

    :cond_0
    iget-object p1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->textureCycles:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles;

    iget-object v0, p2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->textureFrames:Ljava/util/List;

    iget-wide v1, p2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVState$Snapshot;->textureSource:J

    iget-object p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->texturePhases:Ljava/util/Map;

    invoke-virtual {p1, v0, v1, v2, p2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles;->updates(Ljava/util/List;JLjava/util/Map;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Update;

    iget-object v0, p2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Update;->target:Ljava/lang/String;

    const-string v1, "f"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->effectTextures:Ljava/util/Map;

    iget-object v2, p2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Update;->target:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    goto :goto_1

    :cond_1
    iget-object v0, p2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Update;->target:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->textures:[I

    array-length v2, v2

    if-ge v0, v2, :cond_2

    iget-object v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->textures:[I

    aget v0, v2, v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    :goto_1
    if-eqz v0, :cond_3

    const/16 v2, 0xde1

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v2, v0}, Landroid/opengl/GLES20;->glBindTexture(II)V

    iget v5, p2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Update;->x:I

    iget v6, p2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Update;->y:I

    iget v7, p2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Update;->width:I

    iget v8, p2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Update;->height:I

    const/16 v10, 0x1401

    iget-object v11, p2, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVTextureCycles$Update;->rgba:Ljava/nio/ByteBuffer;

    const/16 v3, 0xde1

    const/4 v4, 0x0

    const/16 v9, 0x1908

    invoke-static/range {v3 .. v11}, Landroid/opengl/GLES20;->glTexSubImage2D(IIIIIIIILjava/nio/Buffer;)V

    iget p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->nativeTextureUpdates:I

    add-int/2addr p2, v1

    iput p2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->nativeTextureUpdates:I

    goto :goto_0

    :cond_3
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Native texture update target"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 92
    :cond_4
    return-void

    .line 91
    :cond_5
    :goto_2
    return-void
.end method

.method upload(Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;)V
    .locals 7

    .line 30
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->loaded:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->effectTextures:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    filled-new-array {v1}, [I

    move-result-object v1

    invoke-static {v2, v1, v3}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->effectTextures:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->texturePhases:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->textures:[I

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->textures:[I

    array-length v0, v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->textures:[I

    invoke-static {v0, v1, v3}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    :cond_2
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->buffers:[I

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->buffers:[I

    array-length v0, v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->buffers:[I

    invoke-static {v0, v1, v3}, Landroid/opengl/GLES20;->glDeleteBuffers(I[II)V

    :cond_3
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->sprites:Ljava/util/IdentityHashMap;

    invoke-virtual {v0}, Ljava/util/IdentityHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    filled-new-array {v1}, [I

    move-result-object v1

    invoke-static {v2, v1, v3}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    goto :goto_1

    :cond_4
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->sprites:Ljava/util/IdentityHashMap;

    invoke-virtual {v0}, Ljava/util/IdentityHashMap;->clear()V

    .line 31
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->textures:[Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Texture;

    array-length v0, v0

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->textures:[I

    move v0, v3

    :goto_2
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->textures:[I

    array-length v1, v1

    if-ge v0, v1, :cond_5

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->textures:[Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Texture;

    aget-object v1, v1, v0

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Texture;->rgba:Ljava/nio/ByteBuffer;

    invoke-virtual {v4, v3}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->textures:[I

    iget v5, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Texture;->width:I

    iget v6, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Texture;->height:I

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Texture;->rgba:Ljava/nio/ByteBuffer;

    invoke-static {v5, v6, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->texture(IILjava/nio/Buffer;)I

    move-result v1

    aput v1, v4, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 32
    :cond_5
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->effects:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Source;

    if-eqz v0, :cond_6

    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->effects:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Source;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVEffectAssets$Source;->textures:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    new-array v4, v2, [I

    invoke-static {v2, v4, v3}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    aget v5, v4, v3

    const/16 v6, 0xde1

    invoke-static {v6, v5}, Landroid/opengl/GLES20;->glBindTexture(II)V

    invoke-static {}, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->parameters()V

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/graphics/Bitmap;

    invoke-static {v6, v3, v5, v3}, Landroid/opengl/GLUtils;->texImage2D(IILandroid/graphics/Bitmap;I)V

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->effectTextures:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    aget v4, v4, v3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v5, v1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    .line 33
    :cond_6
    iget-object v0, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->groups:[Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Group;

    array-length v0, v0

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->buffers:[I

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->buffers:[I

    array-length v0, v0

    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->buffers:[I

    invoke-static {v0, v1, v3}, Landroid/opengl/GLES20;->glGenBuffers(I[II)V

    move v0, v3

    :goto_4
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->buffers:[I

    array-length v1, v1

    const v2, 0x8892

    if-ge v0, v1, :cond_7

    iget-object v1, p1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;->groups:[Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Group;

    aget-object v1, v1, v0

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Group;->vertices:Ljava/nio/FloatBuffer;

    invoke-virtual {v4, v3}, Ljava/nio/FloatBuffer;->position(I)Ljava/nio/Buffer;

    iget-object v4, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->buffers:[I

    aget v4, v4, v0

    invoke-static {v2, v4}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Group;->count:I

    mul-int/lit8 v4, v4, 0x2c

    iget-object v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene$Group;->vertices:Ljava/nio/FloatBuffer;

    const v5, 0x88e4

    invoke-static {v2, v4, v1, v5}, Landroid/opengl/GLES20;->glBufferData(IILjava/nio/Buffer;I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    :cond_7
    invoke-static {v2, v3}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    invoke-static {}, Landroid/opengl/GLES20;->glGetError()I

    move-result v0

    if-nez v0, :cond_8

    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->loaded:Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScene;

    .line 34
    return-void

    .line 33
    :cond_8
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Native scene upload failed"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method vertex(FFFFFFF)V
    .locals 1

    .line 117
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestiv/DragonQuestIVScenePainter;->actorVertices:Ljava/nio/FloatBuffer;

    invoke-virtual {v0, p1}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object p1

    invoke-virtual {p1, p4}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object p1

    invoke-virtual {p1, p5}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object p1

    invoke-virtual {p1, p6}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object p1

    invoke-virtual {p1, p7}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object p1

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-virtual {p1, p2}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/nio/FloatBuffer;->put(F)Ljava/nio/FloatBuffer;

    return-void
.end method
