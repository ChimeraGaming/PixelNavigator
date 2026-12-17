.class public final Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;
.super Ljava/lang/Object;
.source "DragonQuestVScenePainter.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Texture;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Textures;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Resources;,
        Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;
    }
.end annotation


# static fields
.field private static final FRAGMENT:Ljava/lang/String; = "precision highp float;uniform sampler2D uTexture;uniform float uTextured;uniform float uAlphaMinimum;varying vec2 vUV;varying vec4 vColor;void main(){vec4 c;if(uTextured>0.5)c=texture2D(uTexture,vUV)*vColor;else c=vec4(vColor.rgb*(128.0/255.0),vColor.a);if(c.a<uAlphaMinimum)discard;gl_FragColor=clamp(c,0.0,1.0);}"

.field private static final TEXTURE_CACHE_BYTES:J = 0x2000000L

.field private static final VERTEX:Ljava/lang/String; = "attribute vec3 aPosition;attribute vec3 aNormal;attribute vec2 aUV;attribute vec4 aColor;uniform mat4 uMatrix;uniform float uAlpha;uniform vec2 uUV;uniform vec4 uLightPosition;uniform vec4 uLightDirection;uniform vec3 uLightColor;uniform vec4 uLightFalloff;uniform vec2 uLightCone;uniform vec3 uLightScale;uniform vec3 uDiffuse;uniform float uBaseActive;uniform mat3 uBaseDirections;uniform mat3 uBaseColors;uniform vec3 uBaseAmbient;uniform vec3 uAmbient;uniform vec3 uEmission;varying vec2 vUV;varying vec4 vColor;void main(){gl_Position=uMatrix*vec4(aPosition,1.0);vUV=aUV+uUV;vec3 color=aColor.rgb;if(uBaseActive>0.5)color*=uDiffuse*(uBaseColors*max(uBaseDirections*aNormal,vec3(0.0)))+uBaseAmbient*uAmbient+uEmission;if(uLightPosition.w>0.5){vec3 delta=(uLightPosition.xyz-aPosition)*uLightScale;float distance=length(delta);if(distance>0.0&&distance<uLightFalloff.x){vec3 direction=delta/distance;float strength=max(0.0,dot(direction,aNormal));if(uLightDirection.w>1.5){float theta=dot(direction,uLightDirection.xyz);if(theta<=uLightCone.y)strength=0.0;else if(uBaseActive>0.5){float coneWidth=abs(uLightCone.x-uLightCone.y);if(coneWidth>=0.0001)strength*=(theta-uLightCone.y)/coneWidth;}else if(theta<uLightCone.x)strength*=(theta-uLightCone.y)/(uLightCone.x-uLightCone.y);}float falloff=uLightFalloff.y+uLightFalloff.z*distance+uLightFalloff.w*distance*distance;color+=uLightColor*uDiffuse*strength*(falloff==0.0?1.0:min(1.0,1.0/falloff));}}if(uLightPosition.w>0.5||uBaseActive>0.5)color=floor(clamp(color,0.0,255.0/128.0)*128.0)/128.0;vColor=vec4(color,aColor.a*uAlpha);}"


# instance fields
.field private alphaMinimum:I

.field private ambient:I

.field private baseActive:I

.field private baseAmbient:I

.field private baseColors:I

.field private baseDirections:I

.field private final combined:[F

.field private diffuse:I

.field private emission:I

.field private faceMode:I

.field private lightColor:I

.field private lightCone:I

.field private lightDirection:I

.field private lightFalloff:I

.field private lightPosition:I

.field private lightScale:I

.field private materialAlpha:I

.field private matrix:I

.field private final model:[F

.field private nativeLights:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;",
            ">;"
        }
    .end annotation
.end field

.field private nativeMaterials:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Value;",
            ">;>;"
        }
    .end annotation
.end field

.field private nativeMatrices:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[F>;"
        }
    .end annotation
.end field

.field private nativeTextures:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Frame;",
            ">;>;"
        }
    .end annotation
.end field

.field private nativeWeights:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[F>;"
        }
    .end annotation
.end field

.field private program:I

.field private resources:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Resources;

.field private textureBytes:J

.field private final textureCache:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Texture;",
            ">;"
        }
    .end annotation
.end field

.field private textureHits:I

.field private textureLoads:I

.field private textured:I

.field private uvOffset:I


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    const/16 v0, 0x900

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->faceMode:I

    .line 16
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->nativeMatrices:Ljava/util/Map;

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->nativeWeights:Ljava/util/Map;

    .line 19
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->nativeTextures:Ljava/util/Map;

    .line 21
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->nativeLights:Ljava/util/Map;

    .line 23
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->nativeMaterials:Ljava/util/Map;

    .line 27
    new-instance v0, Ljava/util/LinkedHashMap;

    const/high16 v1, 0x3f400000    # 0.75f

    const/4 v2, 0x1

    const/16 v3, 0x20

    invoke-direct {v0, v3, v1, v2}, Ljava/util/LinkedHashMap;-><init>(IFZ)V

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->textureCache:Ljava/util/LinkedHashMap;

    .line 29
    const/16 v0, 0x10

    new-array v1, v0, [F

    iput-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->model:[F

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->combined:[F

    return-void
.end method

.method private drawLayer([FJZ)V
    .locals 34

    .line 97
    move-object/from16 v1, p0

    move/from16 v0, p4

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->resources:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Resources;

    if-nez v2, :cond_0

    return-void

    :cond_0
    xor-int/lit8 v2, v0, 0x1

    invoke-static {v2}, Landroid/opengl/GLES20;->glDepthMask(Z)V

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->program:I

    invoke-static {v2}, Landroid/opengl/GLES20;->glUseProgram(I)V

    const/16 v2, 0xb71

    invoke-static {v2}, Landroid/opengl/GLES20;->glEnable(I)V

    const/16 v2, 0x203

    invoke-static {v2}, Landroid/opengl/GLES20;->glDepthFunc(I)V

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->faceMode:I

    const/16 v3, 0xb44

    if-nez v2, :cond_1

    invoke-static {v3}, Landroid/opengl/GLES20;->glDisable(I)V

    goto :goto_0

    :cond_1
    invoke-static {v3}, Landroid/opengl/GLES20;->glEnable(I)V

    const/16 v2, 0x405

    invoke-static {v2}, Landroid/opengl/GLES20;->glCullFace(I)V

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->faceMode:I

    invoke-static {v2}, Landroid/opengl/GLES20;->glFrontFace(I)V

    .line 98
    :goto_0
    const/16 v2, 0xbe2

    invoke-static {v2}, Landroid/opengl/GLES20;->glEnable(I)V

    const/4 v4, 0x1

    if-eqz v0, :cond_2

    move v5, v4

    goto :goto_1

    :cond_2
    const/16 v5, 0x303

    :goto_1
    const/16 v6, 0x302

    invoke-static {v6, v5}, Landroid/opengl/GLES20;->glBlendFunc(II)V

    .line 99
    const v5, 0x84c0

    invoke-static {v5}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    iget v5, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->program:I

    const-string v7, "uTexture"

    invoke-static {v5, v7}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v5

    const/4 v7, 0x0

    invoke-static {v5, v7}, Landroid/opengl/GLES20;->glUniform1i(II)V

    move v5, v7

    :goto_2
    const/4 v8, 0x4

    if-ge v5, v8, :cond_3

    invoke-static {v5}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 100
    :cond_3
    nop

    .line 101
    iget-object v5, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->resources:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Resources;

    iget-object v5, v5, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Resources;->draws:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    const/4 v10, 0x0

    :goto_3
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    const v13, 0x8006

    if-eqz v11, :cond_2d

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;

    .line 102
    iget-boolean v15, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->additive:Z

    if-nez v15, :cond_5

    iget-boolean v15, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->subtractive:Z

    if-eqz v15, :cond_4

    goto :goto_4

    :cond_4
    move v15, v7

    goto :goto_5

    :cond_5
    :goto_4
    move v15, v4

    :goto_5
    if-ne v15, v0, :cond_2c

    iget-object v15, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->nativeMatrices:Ljava/util/Map;

    invoke-interface {v15}, Ljava/util/Map;->isEmpty()Z

    move-result v15

    if-nez v15, :cond_6

    iget-object v15, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->nativeMatrices:Ljava/util/Map;

    iget-object v3, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->mesh:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;->name:Ljava/lang/String;

    invoke-interface {v15, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6

    move-wide/from16 v12, p2

    move v4, v8

    goto/16 :goto_24

    .line 103
    :cond_6
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->nativeMaterials:Ljava/util/Map;

    iget-object v15, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->mesh:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;

    iget-object v15, v15, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;->name:Ljava/lang/String;

    invoke-interface {v3, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map;

    if-nez v3, :cond_7

    const/4 v3, 0x0

    goto :goto_6

    :cond_7
    iget-object v15, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->part:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;

    iget-object v15, v15, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;->material:Ljava/lang/String;

    invoke-interface {v3, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Value;

    :goto_6
    if-eqz v3, :cond_8

    iget v15, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Value;->alpha:F

    const v16, 0x358637bd    # 1.0E-6f

    cmpg-float v15, v15, v16

    if-gtz v15, :cond_8

    move-wide/from16 v12, p2

    move v4, v8

    goto/16 :goto_24

    :cond_8
    iget v15, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->materialAlpha:I

    const/high16 v9, 0x3f800000    # 1.0f

    if-nez v3, :cond_9

    move v2, v9

    goto :goto_7

    :cond_9
    iget v2, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Value;->alpha:F

    :goto_7
    invoke-static {v15, v2}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->uvOffset:I

    if-nez v3, :cond_a

    const/4 v12, 0x0

    goto :goto_8

    :cond_a
    iget v12, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Value;->u:F

    :goto_8
    if-nez v3, :cond_b

    const/4 v14, 0x0

    goto :goto_9

    :cond_b
    iget v14, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Value;->v:F

    :goto_9
    invoke-static {v2, v12, v14}, Landroid/opengl/GLES20;->glUniform2f(IFF)V

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->diffuse:I

    if-nez v3, :cond_c

    move v12, v9

    goto :goto_a

    :cond_c
    iget v12, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Value;->red:F

    :goto_a
    if-nez v3, :cond_d

    move v14, v9

    goto :goto_b

    :cond_d
    iget v14, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Value;->green:F

    :goto_b
    if-nez v3, :cond_e

    move v8, v9

    goto :goto_c

    :cond_e
    iget v8, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Value;->blue:F

    :goto_c
    invoke-static {v2, v12, v14, v8}, Landroid/opengl/GLES20;->glUniform3f(IFFF)V

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->ambient:I

    if-nez v3, :cond_f

    move v8, v9

    goto :goto_d

    :cond_f
    iget-object v8, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Value;->ambient:[F

    aget v8, v8, v7

    :goto_d
    if-nez v3, :cond_10

    move v12, v9

    goto :goto_e

    :cond_10
    iget-object v12, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Value;->ambient:[F

    aget v12, v12, v4

    :goto_e
    const/4 v14, 0x2

    if-nez v3, :cond_11

    move v15, v9

    goto :goto_f

    :cond_11
    iget-object v15, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Value;->ambient:[F

    aget v15, v15, v14

    :goto_f
    invoke-static {v2, v8, v12, v15}, Landroid/opengl/GLES20;->glUniform3f(IFFF)V

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->emission:I

    if-nez v3, :cond_12

    const/4 v8, 0x0

    goto :goto_10

    :cond_12
    iget-object v8, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Value;->emission:[F

    aget v8, v8, v7

    :goto_10
    if-nez v3, :cond_13

    const/4 v12, 0x0

    goto :goto_11

    :cond_13
    iget-object v12, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Value;->emission:[F

    aget v12, v12, v4

    :goto_11
    if-nez v3, :cond_14

    const/4 v3, 0x0

    goto :goto_12

    :cond_14
    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Value;->emission:[F

    aget v3, v3, v14

    :goto_12
    invoke-static {v2, v8, v12, v3}, Landroid/opengl/GLES20;->glUniform3f(IFFF)V

    .line 104
    if-nez v0, :cond_15

    iget-boolean v2, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->framebufferOnly:Z

    if-nez v2, :cond_15

    move v2, v4

    goto :goto_13

    :cond_15
    move v2, v7

    :goto_13
    invoke-static {v2}, Landroid/opengl/GLES20;->glDepthMask(Z)V

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->alphaMinimum:I

    iget-boolean v3, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->framebufferOnly:Z

    if-eqz v3, :cond_16

    const/4 v3, 0x0

    goto :goto_14

    :cond_16
    const/high16 v3, 0x3d000000    # 0.03125f

    :goto_14
    invoke-static {v2, v3}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    .line 105
    iget-boolean v2, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->subtractive:Z

    if-eqz v2, :cond_17

    const v2, 0x800b

    goto :goto_15

    :cond_17
    move v2, v13

    :goto_15
    invoke-static {v2, v13}, Landroid/opengl/GLES20;->glBlendEquationSeparate(II)V

    .line 106
    iget-boolean v2, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->subtractive:Z

    if-eqz v2, :cond_18

    invoke-static {v6, v4, v7, v4}, Landroid/opengl/GLES20;->glBlendFuncSeparate(IIII)V

    goto :goto_17

    :cond_18
    if-eqz v0, :cond_19

    move v2, v4

    goto :goto_16

    :cond_19
    const/16 v2, 0x303

    :goto_16
    invoke-static {v6, v2}, Landroid/opengl/GLES20;->glBlendFunc(II)V

    .line 107
    :goto_17
    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->mesh:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;

    if-eq v2, v10, :cond_20

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->nativeMatrices:Ljava/util/Map;

    iget-object v3, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->mesh:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;->name:Ljava/lang/String;

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [F

    const/16 v3, 0x10

    if-eqz v2, :cond_1a

    iget-object v8, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->model:[F

    invoke-static {v2, v7, v8, v7, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-wide/from16 v12, p2

    goto :goto_18

    :cond_1a
    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->mesh:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;

    move-wide/from16 v12, p2

    invoke-virtual {v2, v12, v13}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;->pose(J)[F

    move-result-object v2

    iget-object v8, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->model:[F

    invoke-static {v2, v8}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->model([F[F)V

    :goto_18
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->combined:[F

    iget-object v8, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->model:[F

    const/16 v22, 0x0

    const/16 v18, 0x0

    const/16 v20, 0x0

    move-object/from16 v17, v2

    move-object/from16 v19, p1

    move-object/from16 v21, v8

    invoke-static/range {v17 .. v22}, Landroid/opengl/Matrix;->multiplyMM([FI[FI[FI)V

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->matrix:I

    iget-object v8, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->combined:[F

    invoke-static {v2, v4, v7, v8, v7}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->nativeLights:Ljava/util/Map;

    iget-object v8, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->mesh:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;

    iget-object v8, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;->name:Ljava/lang/String;

    invoke-interface {v2, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;

    const/16 v8, 0x9

    const/high16 v10, 0x43000000    # 128.0f

    if-eqz v2, :cond_1d

    iget-object v15, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;->base:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Base;

    iget-boolean v15, v15, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Base;->active:Z

    if-eqz v15, :cond_1d

    :try_start_0
    iget-object v15, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;->base:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Base;

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->model:[F

    invoke-virtual {v15, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVBaseLights$Base;->uniforms([F)[F

    move-result-object v6

    new-array v15, v8, [F

    new-array v3, v8, [F

    move v8, v7

    :goto_19
    const/4 v14, 0x3

    if-ge v8, v14, :cond_1c

    move v4, v7

    :goto_1a
    if-ge v4, v14, :cond_1b

    mul-int/lit8 v22, v8, 0x3

    add-int v22, v22, v4

    mul-int/lit8 v23, v8, 0x4

    add-int v24, v23, v4

    aget v24, v6, v24

    aput v24, v15, v22

    add-int/lit8 v23, v23, 0x10

    add-int v23, v23, v4

    aget v23, v6, v23

    div-float v23, v23, v10

    aput v23, v3, v22

    add-int/lit8 v4, v4, 0x1

    goto :goto_1a

    :cond_1b
    add-int/lit8 v8, v8, 0x1

    const/4 v4, 0x1

    const/4 v14, 0x2

    goto :goto_19

    :cond_1c
    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->baseActive:I

    invoke-static {v4, v9}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->baseDirections:I

    const/4 v8, 0x1

    invoke-static {v4, v8, v7, v15, v7}, Landroid/opengl/GLES20;->glUniformMatrix3fv(IIZ[FI)V

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->baseColors:I

    invoke-static {v4, v8, v7, v3, v7}, Landroid/opengl/GLES20;->glUniformMatrix3fv(IIZ[FI)V

    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->baseAmbient:I

    const/16 v4, 0x1c

    aget v4, v6, v4

    div-float/2addr v4, v10

    const/16 v8, 0x1d

    aget v8, v6, v8

    div-float/2addr v8, v10

    const/16 v14, 0x1e

    aget v6, v6, v14

    div-float/2addr v6, v10

    invoke-static {v3, v4, v8, v6}, Landroid/opengl/GLES20;->glUniform3f(IFFF)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1b

    :catch_0
    move-exception v0

    new-instance v2, Ljava/lang/IllegalStateException;

    invoke-direct {v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v2

    :cond_1d
    iget v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->baseActive:I

    const/4 v4, 0x0

    invoke-static {v3, v4}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    :goto_1b
    if-eqz v2, :cond_1f

    iget-boolean v3, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;->active:Z

    if-nez v3, :cond_1e

    goto :goto_1c

    :cond_1e
    :try_start_1
    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->model:[F

    invoke-virtual {v2, v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;->uniforms([F)[F

    move-result-object v3

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->lightPosition:I

    aget v6, v3, v7

    const/4 v8, 0x1

    aget v14, v3, v8

    const/4 v8, 0x2

    aget v8, v3, v8

    invoke-static {v4, v6, v14, v8, v9}, Landroid/opengl/GLES20;->glUniform4f(IFFFF)V

    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->lightDirection:I

    const/4 v6, 0x4

    aget v8, v3, v6

    const/4 v6, 0x5

    aget v6, v3, v6

    const/4 v14, 0x6

    aget v14, v3, v14

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;->kind:I

    int-to-float v2, v2

    invoke-static {v4, v8, v6, v14, v2}, Landroid/opengl/GLES20;->glUniform4f(IFFFF)V

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->lightColor:I

    const/16 v4, 0x8

    aget v4, v3, v4

    div-float/2addr v4, v10

    const/16 v6, 0x9

    aget v6, v3, v6

    div-float/2addr v6, v10

    const/16 v8, 0xa

    aget v8, v3, v8

    div-float/2addr v8, v10

    invoke-static {v2, v4, v6, v8}, Landroid/opengl/GLES20;->glUniform3f(IFFF)V

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->lightFalloff:I

    const/16 v4, 0xd

    aget v4, v3, v4

    const/16 v6, 0xe

    aget v6, v3, v6

    const/16 v8, 0xf

    aget v8, v3, v8

    const/16 v10, 0x10

    aget v10, v3, v10

    invoke-static {v2, v4, v6, v8, v10}, Landroid/opengl/GLES20;->glUniform4f(IFFFF)V

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->lightCone:I

    const/16 v4, 0x11

    aget v4, v3, v4

    const/16 v6, 0x12

    aget v6, v3, v6

    invoke-static {v2, v4, v6}, Landroid/opengl/GLES20;->glUniform2f(IFF)V

    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->lightScale:I

    const/16 v4, 0x14

    aget v4, v3, v4

    const/16 v6, 0x15

    aget v6, v3, v6

    const/16 v8, 0x16

    aget v3, v3, v8

    invoke-static {v2, v4, v6, v3}, Landroid/opengl/GLES20;->glUniform3f(IFFF)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    const/4 v3, 0x0

    goto :goto_1d

    :catch_1
    move-exception v0

    new-instance v2, Ljava/lang/IllegalStateException;

    invoke-direct {v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v2

    :cond_1f
    :goto_1c
    iget v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->lightPosition:I

    const/4 v3, 0x0

    invoke-static {v2, v3, v3, v3, v3}, Landroid/opengl/GLES20;->glUniform4f(IFFFF)V

    :goto_1d
    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->mesh:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;

    move-object v10, v2

    goto :goto_1e

    :cond_20
    move-wide/from16 v12, p2

    const/4 v3, 0x0

    .line 108
    :goto_1e
    iget v2, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->texture:I

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->nativeTextures:Ljava/util/Map;

    iget-object v6, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->mesh:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;->name:Ljava/lang/String;

    invoke-interface {v4, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map;

    if-nez v4, :cond_21

    const/4 v4, 0x0

    goto :goto_1f

    :cond_21
    iget-object v6, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->part:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;

    iget-object v6, v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;->material:Ljava/lang/String;

    invoke-interface {v4, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Frame;

    .line 109
    :goto_1f
    const/16 v6, 0xde1

    if-eqz v4, :cond_27

    iget-object v8, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->paletteSpec:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Palette;

    if-eqz v8, :cond_27

    .line 110
    if-eqz v2, :cond_26

    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->palette:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPaletteIndices;

    if-nez v2, :cond_23

    :try_start_2
    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->resources:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Resources;

    iget-object v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Resources;->loader:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Textures;

    iget-object v8, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->paletteSpec:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Palette;

    iget-object v8, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Palette;->index:Ljava/lang/String;

    invoke-interface {v2, v8}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Textures;->palette(Ljava/lang/String;)Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPaletteIndices;

    move-result-object v2

    iput-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->palette:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPaletteIndices;
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->palette:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPaletteIndices;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPaletteIndices;->width:I

    iget v8, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->width:I

    if-ne v2, v8, :cond_22

    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->palette:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPaletteIndices;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPaletteIndices;->height:I

    iget v8, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->height:I

    if-ne v2, v8, :cond_22

    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->palette:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPaletteIndices;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPaletteIndices;->colors:I

    iget-object v8, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->paletteSpec:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Palette;

    iget v8, v8, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Palette;->colors:I

    if-ne v2, v8, :cond_22

    goto :goto_20

    :cond_22
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Native indexed texture dimensions"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :catch_2
    move-exception v0

    new-instance v2, Ljava/lang/IllegalStateException;

    invoke-direct {v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v2

    .line 111
    :cond_23
    :goto_20
    iget v2, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->dynamicTexture:I

    if-nez v2, :cond_24

    const/4 v2, 0x1

    new-array v8, v2, [I

    invoke-static {v2, v8, v7}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    aget v2, v8, v7

    iput v2, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->dynamicTexture:I

    iget v2, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->dynamicTexture:I

    invoke-static {v6, v2}, Landroid/opengl/GLES20;->glBindTexture(II)V

    const/16 v2, 0x2801

    const/16 v8, 0x2601

    invoke-static {v6, v2, v8}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    const/16 v2, 0x2800

    invoke-static {v6, v2, v8}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    const/16 v2, 0x2802

    const/16 v8, 0x2901

    invoke-static {v6, v2, v8}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    const/16 v2, 0x2803

    invoke-static {v6, v2, v8}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    iget v2, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->width:I

    iget v8, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->height:I

    mul-int/2addr v2, v8

    const/4 v8, 0x4

    mul-int/2addr v2, v8

    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    iput-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->pixels:Ljava/nio/ByteBuffer;

    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->palette:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPaletteIndices;

    iget-object v8, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->pixels:Ljava/nio/ByteBuffer;

    invoke-virtual {v2, v4, v8}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPaletteIndices;->rgba(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Frame;Ljava/nio/ByteBuffer;)V

    iget v2, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->width:I

    iget v8, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->height:I

    const/16 v29, 0x1401

    iget-object v14, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->pixels:Ljava/nio/ByteBuffer;

    const/16 v22, 0xde1

    const/16 v23, 0x0

    const/16 v24, 0x1908

    const/16 v27, 0x0

    const/16 v28, 0x1908

    move/from16 v25, v2

    move/from16 v26, v8

    move-object/from16 v30, v14

    invoke-static/range {v22 .. v30}, Landroid/opengl/GLES20;->glTexImage2D(IIIIIIIILjava/nio/Buffer;)V

    iput-object v4, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->frame:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Frame;

    goto :goto_21

    .line 112
    :cond_24
    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->frame:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Frame;

    if-eq v2, v4, :cond_25

    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->palette:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPaletteIndices;

    iget-object v8, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->pixels:Ljava/nio/ByteBuffer;

    invoke-virtual {v2, v4, v8}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVPaletteIndices;->rgba(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Frame;Ljava/nio/ByteBuffer;)V

    iget v2, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->dynamicTexture:I

    invoke-static {v6, v2}, Landroid/opengl/GLES20;->glBindTexture(II)V

    iget v2, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->width:I

    iget v8, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->height:I

    const/16 v29, 0x1401

    iget-object v14, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->pixels:Ljava/nio/ByteBuffer;

    const/16 v22, 0xde1

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v28, 0x1908

    move/from16 v26, v2

    move/from16 v27, v8

    move-object/from16 v30, v14

    invoke-static/range {v22 .. v30}, Landroid/opengl/GLES20;->glTexSubImage2D(IIIIIIIILjava/nio/Buffer;)V

    iput-object v4, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->frame:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Frame;

    .line 113
    :cond_25
    :goto_21
    iget v2, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->dynamicTexture:I

    goto :goto_22

    .line 110
    :cond_26
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Native palette texture missing"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 115
    :cond_27
    :goto_22
    iget v4, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->textured:I

    if-nez v2, :cond_28

    move v9, v3

    :cond_28
    invoke-static {v4, v9}, Landroid/opengl/GLES20;->glUniform1f(IF)V

    invoke-static {v6, v2}, Landroid/opengl/GLES20;->glBindTexture(II)V

    .line 116
    iget v2, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->vertices:I

    const v3, 0x8892

    invoke-static {v3, v2}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    .line 117
    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->part:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;->auxiliaryPackets:I

    if-lez v2, :cond_2b

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->nativeWeights:Ljava/util/Map;

    iget-object v3, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->mesh:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;->name:Ljava/lang/String;

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [F

    iget-object v3, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->weights:[F

    invoke-static {v2, v3}, Ljava/util/Arrays;->equals([F[F)Z

    move-result v3

    if-nez v3, :cond_2b

    .line 118
    iget-object v3, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->animated:Ljava/nio/FloatBuffer;

    if-nez v3, :cond_29

    iget-object v3, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->part:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;->vertexCount:I

    mul-int/lit8 v3, v3, 0x30

    invoke-static {v3}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->asFloatBuffer()Ljava/nio/FloatBuffer;

    move-result-object v3

    iput-object v3, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->animated:Ljava/nio/FloatBuffer;

    .line 119
    :cond_29
    iget-object v3, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->part:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;->vertexCount:I

    mul-int/lit8 v3, v3, 0x30

    iget-object v4, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->part:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;

    iget-object v6, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->animated:Ljava/nio/FloatBuffer;

    invoke-virtual {v4, v2, v6}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;->vertices([FLjava/nio/FloatBuffer;)Ljava/nio/FloatBuffer;

    move-result-object v4

    const v6, 0x8892

    invoke-static {v6, v7, v3, v4}, Landroid/opengl/GLES20;->glBufferSubData(IIILjava/nio/Buffer;)V

    if-nez v2, :cond_2a

    const/4 v2, 0x0

    goto :goto_23

    :cond_2a
    invoke-virtual {v2}, [F->clone()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [F

    :goto_23
    iput-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->weights:[F

    .line 121
    :cond_2b
    const/16 v26, 0x30

    const/16 v27, 0xc

    const/16 v22, 0x3

    const/16 v23, 0x3

    const/16 v24, 0x1406

    const/16 v25, 0x0

    invoke-static/range {v22 .. v27}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZII)V

    const/16 v32, 0x30

    const/16 v33, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x3

    const/16 v30, 0x1406

    const/16 v31, 0x0

    invoke-static/range {v28 .. v33}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZII)V

    const/16 v27, 0x18

    const/16 v22, 0x1

    const/16 v23, 0x2

    invoke-static/range {v22 .. v27}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZII)V

    const/16 v33, 0x20

    const/16 v28, 0x2

    const/16 v29, 0x4

    invoke-static/range {v28 .. v33}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZII)V

    .line 122
    iget v2, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->indices:I

    const v3, 0x8893

    invoke-static {v3, v2}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    iget-object v2, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->part:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;

    iget v2, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;->indexCount:I

    const/16 v3, 0x1403

    const/4 v4, 0x4

    invoke-static {v4, v2, v3, v7}, Landroid/opengl/GLES20;->glDrawElements(IIII)V

    .line 123
    move v8, v4

    const/16 v2, 0xbe2

    const/4 v4, 0x1

    const/16 v6, 0x302

    goto/16 :goto_3

    .line 102
    :cond_2c
    move-wide/from16 v12, p2

    move v4, v8

    .line 101
    :goto_24
    move v8, v4

    const/16 v2, 0xbe2

    const/4 v4, 0x1

    const/16 v6, 0x302

    goto/16 :goto_3

    .line 124
    :cond_2d
    move v4, v8

    const v0, 0x8892

    invoke-static {v0, v7}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    const v0, 0x8893

    invoke-static {v0, v7}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    :goto_25
    if-ge v7, v4, :cond_2e

    invoke-static {v7}, Landroid/opengl/GLES20;->glDisableVertexAttribArray(I)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_25

    :cond_2e
    const/16 v0, 0xbe2

    invoke-static {v0}, Landroid/opengl/GLES20;->glDisable(I)V

    invoke-static {v13}, Landroid/opengl/GLES20;->glBlendEquation(I)V

    const/4 v0, 0x1

    invoke-static {v0}, Landroid/opengl/GLES20;->glDepthMask(Z)V

    .line 125
    return-void
.end method

.method public static model([F[F)V
    .locals 19

    .line 80
    move-object/from16 v0, p1

    const/4 v1, 0x3

    aget v1, p0, v1

    neg-float v1, v1

    const/4 v2, 0x4

    aget v3, p0, v2

    neg-float v3, v3

    const/4 v4, 0x5

    aget v5, p0, v4

    neg-float v5, v5

    const/4 v6, 0x6

    aget v7, p0, v6

    .line 81
    const/4 v8, 0x0

    invoke-static {v0, v8}, Ljava/util/Arrays;->fill([FF)V

    mul-float v8, v3, v3

    mul-float v9, v5, v5

    add-float v10, v8, v9

    const/high16 v11, 0x40000000    # 2.0f

    mul-float/2addr v10, v11

    const/high16 v12, 0x3f800000    # 1.0f

    sub-float v10, v12, v10

    const/4 v13, 0x0

    aget v14, p0, v13

    mul-float/2addr v10, v14

    aput v10, v0, v13

    mul-float v10, v1, v3

    mul-float v14, v5, v7

    add-float v15, v10, v14

    mul-float/2addr v15, v11

    aget v16, p0, v13

    mul-float v15, v15, v16

    const/16 v16, 0x1

    aput v15, v0, v16

    mul-float v15, v1, v5

    mul-float v17, v3, v7

    sub-float v18, v15, v17

    mul-float v18, v18, v11

    aget v13, p0, v13

    mul-float v18, v18, v13

    const/4 v13, 0x2

    aput v18, v0, v13

    .line 82
    sub-float/2addr v10, v14

    mul-float/2addr v10, v11

    aget v14, p0, v16

    mul-float/2addr v10, v14

    aput v10, v0, v2

    mul-float v2, v1, v1

    add-float/2addr v9, v2

    mul-float/2addr v9, v11

    sub-float v9, v12, v9

    aget v10, p0, v16

    mul-float/2addr v9, v10

    aput v9, v0, v4

    mul-float/2addr v3, v5

    mul-float/2addr v1, v7

    add-float v4, v3, v1

    mul-float/2addr v4, v11

    aget v5, p0, v16

    mul-float/2addr v4, v5

    aput v4, v0, v6

    .line 83
    add-float v15, v15, v17

    mul-float/2addr v15, v11

    aget v4, p0, v13

    mul-float/2addr v15, v4

    const/16 v4, 0x8

    aput v15, v0, v4

    sub-float/2addr v3, v1

    mul-float/2addr v3, v11

    aget v1, p0, v13

    mul-float/2addr v3, v1

    const/16 v1, 0x9

    aput v3, v0, v1

    add-float/2addr v2, v8

    mul-float/2addr v2, v11

    sub-float v2, v12, v2

    aget v3, p0, v13

    mul-float/2addr v2, v3

    const/16 v3, 0xa

    aput v2, v0, v3

    .line 84
    const/4 v2, 0x7

    aget v2, p0, v2

    const/16 v3, 0xc

    aput v2, v0, v3

    const/16 v2, 0xd

    aget v3, p0, v4

    aput v3, v0, v2

    const/16 v2, 0xe

    aget v1, p0, v1

    aput v1, v0, v2

    const/16 v1, 0xf

    aput v12, v0, v1

    .line 85
    return-void
.end method

.method private static shader(ILjava/lang/String;)I
    .locals 2

    .line 41
    invoke-static {p0}, Landroid/opengl/GLES20;->glCreateShader(I)I

    move-result p0

    invoke-static {p0, p1}, Landroid/opengl/GLES20;->glShaderSource(ILjava/lang/String;)V

    invoke-static {p0}, Landroid/opengl/GLES20;->glCompileShader(I)V

    const/4 p1, 0x1

    new-array p1, p1, [I

    const v0, 0x8b81

    const/4 v1, 0x0

    invoke-static {p0, v0, p1, v1}, Landroid/opengl/GLES20;->glGetShaderiv(II[II)V

    .line 42
    aget p1, p1, v1

    if-eqz p1, :cond_0

    return p0

    :cond_0
    invoke-static {p0}, Landroid/opengl/GLES20;->glGetShaderInfoLog(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    new-instance p0, Ljava/lang/IllegalStateException;

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private texture(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Textures;)I
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 53
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->textureCache:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Texture;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->textureHits:I

    add-int/2addr p1, v1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->textureHits:I

    iget p1, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Texture;->id:I

    return p1

    .line 54
    :cond_0
    invoke-interface {p2, p1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Textures;->load(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p2

    if-eqz p2, :cond_1

    new-array v0, v1, [I

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glGenTextures(I[II)V

    .line 55
    :try_start_0
    aget v3, v0, v2

    const/16 v4, 0xde1

    invoke-static {v4, v3}, Landroid/opengl/GLES20;->glBindTexture(II)V

    const/16 v3, 0x2801

    const/16 v5, 0x2601

    invoke-static {v4, v3, v5}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    const/16 v3, 0x2800

    invoke-static {v4, v3, v5}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    const/16 v3, 0x2802

    const/16 v5, 0x2901

    invoke-static {v4, v3, v5}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    const/16 v3, 0x2803

    invoke-static {v4, v3, v5}, Landroid/opengl/GLES20;->glTexParameteri(III)V

    invoke-static {v4, v2, p2, v2}, Landroid/opengl/GLUtils;->texImage2D(IILandroid/graphics/Bitmap;I)V

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-long v3, v3

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-long v5, v5

    mul-long/2addr v3, v5

    const-wide/16 v5, 0x4

    mul-long/2addr v3, v5

    iget-object v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->textureCache:Ljava/util/LinkedHashMap;

    new-instance v6, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Texture;

    aget v8, v0, v2

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v11

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v12

    move-object v7, v6

    move-wide v9, v3

    invoke-direct/range {v7 .. v12}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Texture;-><init>(IJII)V

    invoke-virtual {v5, p1, v6}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-wide v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->textureBytes:J

    add-long/2addr v5, v3

    iput-wide v5, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->textureBytes:J

    iget p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->textureLoads:I

    add-int/2addr p1, v1

    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->textureLoads:I

    aget p1, v0, v2
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 56
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->recycle()V

    .line 55
    return p1

    .line 56
    :catchall_0
    move-exception p1

    goto :goto_0

    :catch_0
    move-exception p1

    :try_start_1
    invoke-static {v1, v0, v2}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->recycle()V

    throw p1

    .line 54
    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Native texture unavailable"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private trimTextures()V
    .locals 7

    .line 59
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->resources:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Resources;

    if-nez v0, :cond_0

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->resources:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Resources;

    iget-object v0, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Resources;->textures:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    :goto_0
    iget-object v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->textureCache:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    iget-wide v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->textureBytes:J

    const-wide/32 v4, 0x2000000

    cmp-long v2, v2, v4

    if-lez v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_1

    :cond_1
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Texture;

    iget v3, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Texture;->id:I

    filled-new-array {v3}, [I

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    invoke-static {v5, v3, v4}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    iget-wide v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->textureBytes:J

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Texture;

    iget-wide v5, v2, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Texture;->bytes:J

    sub-long/2addr v3, v5

    iput-wide v3, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->textureBytes:J

    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    goto :goto_1

    .line 60
    :cond_2
    return-void
.end method


# virtual methods
.method public close()V
    .locals 4

    .line 126
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->resources:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Resources;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->resources:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Resources;

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Resources;->delete()V

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->resources:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Resources;

    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->textureCache:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Texture;

    iget v1, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Texture;->id:I

    filled-new-array {v1}, [I

    move-result-object v1

    const/4 v3, 0x1

    invoke-static {v3, v1, v2}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->textureCache:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->textureBytes:J

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->program:I

    if-eqz v0, :cond_2

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->program:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    :cond_2
    iput v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->program:I

    return-void
.end method

.method public draw([FJII)V
    .locals 0

    .line 90
    invoke-virtual/range {p0 .. p5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->drawBase([FJII)V

    invoke-virtual/range {p0 .. p5}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->drawEffects([FJII)V

    return-void
.end method

.method public drawAdditionalBase([FJII)V
    .locals 1

    .line 94
    const/4 v0, 0x0

    invoke-static {v0, v0, p4, p5}, Landroid/opengl/GLES20;->glViewport(IIII)V

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->drawLayer([FJZ)V

    return-void
.end method

.method public drawBase([FJII)V
    .locals 1

    .line 92
    const/4 v0, 0x0

    invoke-static {v0, v0, p4, p5}, Landroid/opengl/GLES20;->glViewport(IIII)V

    const/4 p4, 0x1

    invoke-static {p4}, Landroid/opengl/GLES20;->glDepthMask(Z)V

    const/4 p4, 0x0

    const/high16 p5, 0x3f800000    # 1.0f

    invoke-static {p4, p4, p4, p5}, Landroid/opengl/GLES20;->glClearColor(FFFF)V

    const/16 p4, 0x4100

    invoke-static {p4}, Landroid/opengl/GLES20;->glClear(I)V

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->drawLayer([FJZ)V

    .line 93
    return-void
.end method

.method public drawEffects([FJII)V
    .locals 1

    .line 95
    const/4 v0, 0x0

    invoke-static {v0, v0, p4, p5}, Landroid/opengl/GLES20;->glViewport(IIII)V

    const/4 p4, 0x1

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->drawLayer([FJZ)V

    return-void
.end method

.method public initialize()V
    .locals 7

    .line 45
    const v0, 0x8b31

    const-string v1, "attribute vec3 aPosition;attribute vec3 aNormal;attribute vec2 aUV;attribute vec4 aColor;uniform mat4 uMatrix;uniform float uAlpha;uniform vec2 uUV;uniform vec4 uLightPosition;uniform vec4 uLightDirection;uniform vec3 uLightColor;uniform vec4 uLightFalloff;uniform vec2 uLightCone;uniform vec3 uLightScale;uniform vec3 uDiffuse;uniform float uBaseActive;uniform mat3 uBaseDirections;uniform mat3 uBaseColors;uniform vec3 uBaseAmbient;uniform vec3 uAmbient;uniform vec3 uEmission;varying vec2 vUV;varying vec4 vColor;void main(){gl_Position=uMatrix*vec4(aPosition,1.0);vUV=aUV+uUV;vec3 color=aColor.rgb;if(uBaseActive>0.5)color*=uDiffuse*(uBaseColors*max(uBaseDirections*aNormal,vec3(0.0)))+uBaseAmbient*uAmbient+uEmission;if(uLightPosition.w>0.5){vec3 delta=(uLightPosition.xyz-aPosition)*uLightScale;float distance=length(delta);if(distance>0.0&&distance<uLightFalloff.x){vec3 direction=delta/distance;float strength=max(0.0,dot(direction,aNormal));if(uLightDirection.w>1.5){float theta=dot(direction,uLightDirection.xyz);if(theta<=uLightCone.y)strength=0.0;else if(uBaseActive>0.5){float coneWidth=abs(uLightCone.x-uLightCone.y);if(coneWidth>=0.0001)strength*=(theta-uLightCone.y)/coneWidth;}else if(theta<uLightCone.x)strength*=(theta-uLightCone.y)/(uLightCone.x-uLightCone.y);}float falloff=uLightFalloff.y+uLightFalloff.z*distance+uLightFalloff.w*distance*distance;color+=uLightColor*uDiffuse*strength*(falloff==0.0?1.0:min(1.0,1.0/falloff));}}if(uLightPosition.w>0.5||uBaseActive>0.5)color=floor(clamp(color,0.0,255.0/128.0)*128.0)/128.0;vColor=vec4(color,aColor.a*uAlpha);}"

    invoke-static {v0, v1}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->shader(ILjava/lang/String;)I

    move-result v0

    const v1, 0x8b30

    const-string v2, "precision highp float;uniform sampler2D uTexture;uniform float uTextured;uniform float uAlphaMinimum;varying vec2 vUV;varying vec4 vColor;void main(){vec4 c;if(uTextured>0.5)c=texture2D(uTexture,vUV)*vColor;else c=vec4(vColor.rgb*(128.0/255.0),vColor.a);if(c.a<uAlphaMinimum)discard;gl_FragColor=clamp(c,0.0,1.0);}"

    invoke-static {v1, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->shader(ILjava/lang/String;)I

    move-result v1

    .line 46
    invoke-static {}, Landroid/opengl/GLES20;->glCreateProgram()I

    move-result v2

    iput v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->program:I

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->program:I

    invoke-static {v2, v0}, Landroid/opengl/GLES20;->glAttachShader(II)V

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->program:I

    invoke-static {v2, v1}, Landroid/opengl/GLES20;->glAttachShader(II)V

    .line 47
    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->program:I

    const-string v3, "aPosition"

    const/4 v4, 0x0

    invoke-static {v2, v4, v3}, Landroid/opengl/GLES20;->glBindAttribLocation(IILjava/lang/String;)V

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->program:I

    const-string v3, "aUV"

    const/4 v5, 0x1

    invoke-static {v2, v5, v3}, Landroid/opengl/GLES20;->glBindAttribLocation(IILjava/lang/String;)V

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->program:I

    const/4 v3, 0x2

    const-string v6, "aColor"

    invoke-static {v2, v3, v6}, Landroid/opengl/GLES20;->glBindAttribLocation(IILjava/lang/String;)V

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->program:I

    const/4 v3, 0x3

    const-string v6, "aNormal"

    invoke-static {v2, v3, v6}, Landroid/opengl/GLES20;->glBindAttribLocation(IILjava/lang/String;)V

    iget v2, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->program:I

    invoke-static {v2}, Landroid/opengl/GLES20;->glLinkProgram(I)V

    invoke-static {v0}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    invoke-static {v1}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    .line 48
    new-array v0, v5, [I

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->program:I

    const v2, 0x8b82

    invoke-static {v1, v2, v0, v4}, Landroid/opengl/GLES20;->glGetProgramiv(II[II)V

    aget v0, v0, v4

    if-eqz v0, :cond_0

    .line 49
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->program:I

    const-string v1, "uBaseActive"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->baseActive:I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->program:I

    const-string v1, "uBaseDirections"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->baseDirections:I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->program:I

    const-string v1, "uBaseColors"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->baseColors:I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->program:I

    const-string v1, "uBaseAmbient"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->baseAmbient:I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->program:I

    const-string v1, "uAmbient"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->ambient:I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->program:I

    const-string v1, "uEmission"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->emission:I

    .line 50
    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->program:I

    const-string v1, "uLightPosition"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->lightPosition:I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->program:I

    const-string v1, "uLightDirection"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->lightDirection:I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->program:I

    const-string v1, "uLightColor"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->lightColor:I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->program:I

    const-string v1, "uLightFalloff"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->lightFalloff:I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->program:I

    const-string v1, "uLightCone"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->lightCone:I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->program:I

    const-string v1, "uLightScale"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->lightScale:I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->program:I

    const-string v1, "uDiffuse"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->diffuse:I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->program:I

    const-string v1, "uAlpha"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->materialAlpha:I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->program:I

    const-string v1, "uUV"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->uvOffset:I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->program:I

    const-string v1, "uMatrix"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->matrix:I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->program:I

    const-string v1, "uTextured"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->textured:I

    iget v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->program:I

    const-string v1, "uAlphaMinimum"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->alphaMinimum:I

    .line 51
    return-void

    .line 48
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    iget v1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->program:I

    invoke-static {v1}, Landroid/opengl/GLES20;->glGetProgramInfoLog(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setFaceCulling(I)V
    .locals 1

    .line 87
    if-eqz p1, :cond_1

    const/16 v0, 0x901

    if-eq p1, v0, :cond_1

    const/16 v0, 0x900

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Native winding mode"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 88
    :cond_1
    :goto_0
    iput p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->faceMode:I

    .line 89
    return-void
.end method

.method public setNativeLights(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVLighting$Light;",
            ">;)V"
        }
    .end annotation

    .line 22
    if-nez p1, :cond_0

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object p1

    :cond_0
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->nativeLights:Ljava/util/Map;

    return-void
.end method

.method public setNativeMaterials(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVMaterials$Value;",
            ">;>;)V"
        }
    .end annotation

    .line 24
    if-nez p1, :cond_0

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object p1

    :cond_0
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->nativeMaterials:Ljava/util/Map;

    return-void
.end method

.method public setNativeMatrices(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[F>;)V"
        }
    .end annotation

    .line 17
    if-nez p1, :cond_0

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object p1

    :cond_0
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->nativeMatrices:Ljava/util/Map;

    return-void
.end method

.method public setNativeTextures(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVTextureFrames$Frame;",
            ">;>;)V"
        }
    .end annotation

    .line 20
    if-nez p1, :cond_0

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object p1

    :cond_0
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->nativeTextures:Ljava/util/Map;

    return-void
.end method

.method public setNativeWeights(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[F>;)V"
        }
    .end annotation

    .line 18
    if-nez p1, :cond_0

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object p1

    :cond_0
    iput-object p1, p0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->nativeWeights:Ljava/util/Map;

    return-void
.end method

.method public upload(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Textures;)V
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 62
    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p2

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->resources:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Resources;

    if-eqz v3, :cond_0

    iget-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->resources:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Resources;

    iget-object v3, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Resources;->scene:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;

    if-ne v3, v0, :cond_0

    return-void

    :cond_0
    new-instance v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Resources;

    const/4 v4, 0x0

    invoke-direct {v3, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Resources;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$1;)V

    iput-object v0, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Resources;->scene:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;

    iput-object v2, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Resources;->loader:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Textures;

    new-instance v5, Ljava/util/HashSet;

    iget-object v6, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->textureCache:Ljava/util/LinkedHashMap;

    invoke-virtual {v6}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 64
    const/4 v6, 0x1

    const/4 v9, 0x0

    :try_start_0
    iget-object v10, v0, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->meshes:Ljava/util/List;

    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_0
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_5

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;

    iget-object v12, v11, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;->parts:Ljava/util/List;

    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_1
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_4

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;

    .line 65
    nop

    .line 66
    iget-object v14, v13, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;->texture:Ljava/lang/String;

    invoke-virtual {v14}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-nez v14, :cond_2

    .line 67
    iget-object v14, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Resources;->textures:Ljava/util/Map;

    iget-object v15, v13, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;->texture:Ljava/lang/String;

    invoke-interface {v14, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Integer;

    .line 68
    if-nez v14, :cond_1

    iget-object v14, v13, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;->texture:Ljava/lang/String;

    invoke-direct {v1, v14, v2}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->texture(Ljava/lang/String;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Textures;)I

    move-result v14

    iget-object v15, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Resources;->textures:Ljava/util/Map;

    iget-object v7, v13, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;->texture:Ljava/lang/String;

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v15, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    :cond_1
    invoke-virtual {v14}, Ljava/lang/Integer;->intValue()I

    move-result v14

    goto :goto_2

    .line 66
    :cond_2
    move v14, v9

    .line 70
    :goto_2
    const/4 v7, 0x2

    new-array v8, v7, [I

    invoke-static {v7, v8, v9}, Landroid/opengl/GLES20;->glGenBuffers(I[II)V

    new-instance v15, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;

    invoke-direct {v15, v4}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;-><init>(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$1;)V

    iput-object v11, v15, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->mesh:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;

    iput-object v13, v15, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->part:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;

    invoke-virtual {v0, v11, v13}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->isAdditive(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;)Z

    move-result v4

    iput-boolean v4, v15, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->additive:Z

    invoke-virtual {v0, v11, v13}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->isSubtractive(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;)Z

    move-result v4

    iput-boolean v4, v15, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->subtractive:Z

    invoke-virtual {v0, v11, v13}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->isFramebufferOnly(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;)Z

    move-result v4

    iput-boolean v4, v15, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->framebufferOnly:Z

    aget v4, v8, v9

    iput v4, v15, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->vertices:I

    aget v4, v8, v6

    iput v4, v15, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->indices:I

    iput v14, v15, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->texture:I

    invoke-virtual {v0, v11, v13}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene;->palette(Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Mesh;Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;)Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Palette;

    move-result-object v4

    iput-object v4, v15, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->paletteSpec:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Palette;

    if-eqz v14, :cond_3

    iget-object v4, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->textureCache:Ljava/util/LinkedHashMap;

    iget-object v8, v13, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;->texture:Ljava/lang/String;

    invoke-virtual {v4, v8}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Texture;

    iget v8, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Texture;->width:I

    iput v8, v15, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->width:I

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Texture;->height:I

    iput v4, v15, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->height:I

    :cond_3
    iget-object v4, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Resources;->draws:Ljava/util/List;

    invoke-interface {v4, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 71
    iget v4, v15, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->vertices:I

    const v8, 0x8892

    invoke-static {v8, v4}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    iget v4, v13, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;->vertexCount:I

    mul-int/lit8 v4, v4, 0x30

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;->vertices()Ljava/nio/FloatBuffer;

    move-result-object v8

    const v14, 0x88e4

    const v6, 0x8892

    invoke-static {v6, v4, v8, v14}, Landroid/opengl/GLES20;->glBufferData(IILjava/nio/Buffer;I)V

    .line 72
    iget v4, v15, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Draw;->indices:I

    const v6, 0x8893

    invoke-static {v6, v4}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    iget v4, v13, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;->indexCount:I

    mul-int/2addr v4, v7

    invoke-virtual {v13}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScene$Part;->indices()Ljava/nio/ShortBuffer;

    move-result-object v7

    invoke-static {v6, v4, v7, v14}, Landroid/opengl/GLES20;->glBufferData(IILjava/nio/Buffer;I)V

    .line 73
    const/4 v4, 0x0

    const/4 v6, 0x1

    goto/16 :goto_1

    .line 64
    :cond_4
    const/4 v4, 0x0

    const/4 v6, 0x1

    goto/16 :goto_0

    .line 74
    :cond_5
    invoke-static {}, Landroid/opengl/GLES20;->glGetError()I

    move-result v0

    if-nez v0, :cond_7

    .line 75
    iget-object v0, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->resources:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Resources;

    iput-object v3, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->resources:Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Resources;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Resources;->delete()V

    :cond_6
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->trimTextures()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 77
    const v2, 0x8892

    invoke-static {v2, v9}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    const v2, 0x8893

    invoke-static {v2, v9}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    .line 78
    return-void

    .line 74
    :cond_7
    :try_start_1
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Native geometry upload failed"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 77
    :catchall_0
    move-exception v0

    goto :goto_5

    .line 76
    :catch_0
    move-exception v0

    goto :goto_3

    :catch_1
    move-exception v0

    :goto_3
    :try_start_2
    invoke-virtual {v3}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Resources;->delete()V

    iget-object v2, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->textureCache:Ljava/util/LinkedHashMap;

    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_9

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v5, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_8

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Texture;

    iget v4, v4, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Texture;->id:I

    filled-new-array {v4}, [I

    move-result-object v4

    const/4 v6, 0x1

    invoke-static {v6, v4, v9}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    iget-wide v7, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->textureBytes:J

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Texture;

    iget-wide v3, v3, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter$Texture;->bytes:J

    sub-long/2addr v7, v3

    iput-wide v7, v1, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->textureBytes:J

    invoke-interface {v2}, Ljava/util/Iterator;->remove()V

    goto :goto_4

    :cond_8
    const/4 v6, 0x1

    goto :goto_4

    :cond_9
    invoke-direct/range {p0 .. p0}, Lcom/chimeragaming/pixelnavigator/games/dragonquestv/DragonQuestVScenePainter;->trimTextures()V

    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 77
    :goto_5
    const v2, 0x8892

    invoke-static {v2, v9}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    const v2, 0x8893

    invoke-static {v2, v9}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    throw v0
.end method
