package com.chimeragaming.pixelnavigator.games.dragonquestv;

import android.graphics.Bitmap;
import android.opengl.GLES20;
import android.opengl.GLUtils;
import android.opengl.Matrix;
import java.io.IOException;
import java.util.*;

/** Native mesh drawing. Camera and auxiliary-effect selection belong to the live scene controller. */
public final class DragonQuestVScenePainter implements AutoCloseable {
    public interface Textures { Bitmap load(String key)throws IOException;default DragonQuestVPaletteIndices palette(String key)throws IOException{throw new IOException("Native palette pixels unavailable");} }
    private static final String VERTEX="attribute vec3 aPosition;attribute vec3 aNormal;attribute vec2 aUV;attribute vec4 aColor;uniform mat4 uMatrix;uniform float uAlpha;uniform vec2 uUV;uniform vec4 uLightPosition;uniform vec4 uLightDirection;uniform vec3 uLightColor;uniform vec4 uLightFalloff;uniform vec2 uLightCone;uniform vec3 uLightScale;uniform vec3 uDiffuse;uniform float uBaseActive;uniform mat3 uBaseDirections;uniform mat3 uBaseColors;uniform vec3 uBaseAmbient;uniform vec3 uAmbient;uniform vec3 uEmission;varying vec2 vUV;varying vec4 vColor;void main(){gl_Position=uMatrix*vec4(aPosition,1.0);vUV=aUV+uUV;vec3 color=aColor.rgb;if(uBaseActive>0.5)color*=uDiffuse*(uBaseColors*max(uBaseDirections*aNormal,vec3(0.0)))+uBaseAmbient*uAmbient+uEmission;if(uLightPosition.w>0.5){vec3 delta=(uLightPosition.xyz-aPosition)*uLightScale;float distance=length(delta);if(distance>0.0&&distance<uLightFalloff.x){vec3 direction=delta/distance;float strength=max(0.0,dot(direction,aNormal));if(uLightDirection.w>1.5){float theta=dot(direction,uLightDirection.xyz);if(theta<=uLightCone.y)strength=0.0;else if(uBaseActive>0.5){float coneWidth=abs(uLightCone.x-uLightCone.y);if(coneWidth>=0.0001)strength*=(theta-uLightCone.y)/coneWidth;}else if(theta<uLightCone.x)strength*=(theta-uLightCone.y)/(uLightCone.x-uLightCone.y);}float falloff=uLightFalloff.y+uLightFalloff.z*distance+uLightFalloff.w*distance*distance;color+=uLightColor*uDiffuse*strength*(falloff==0.0?1.0:min(1.0,1.0/falloff));}}if(uLightPosition.w>0.5||uBaseActive>0.5)color=floor(clamp(color,0.0,255.0/128.0)*128.0)/128.0;vColor=vec4(color,aColor.a*uAlpha);}";
    private static final String FRAGMENT="precision highp float;uniform sampler2D uTexture;uniform float uTextured;uniform float uAlphaMinimum;varying vec2 vUV;varying vec4 vColor;void main(){vec4 c;if(uTextured>0.5)c=texture2D(uTexture,vUV)*vColor;else c=vec4(vColor.rgb*(128.0/255.0),vColor.a);if(c.a<uAlphaMinimum)discard;gl_FragColor=clamp(c,0.0,1.0);}";
    private int baseActive,baseDirections,baseColors,baseAmbient,ambient,emission;private int lightPosition,lightDirection,lightColor,lightFalloff,lightCone,lightScale,diffuse;private int program,matrix,textured,alphaMinimum,materialAlpha,uvOffset,faceMode=GLES20.GL_CW;
    private Resources resources;private Map<String,float[]> nativeMatrices=Collections.emptyMap(),nativeWeights=Collections.emptyMap();
    public void setNativeMatrices(Map<String,float[]> value){nativeMatrices=value==null?Collections.emptyMap():value;}
    public void setNativeWeights(Map<String,float[]> value){nativeWeights=value==null?Collections.emptyMap():value;}
    private Map<String,Map<String,DragonQuestVTextureFrames.Frame>> nativeTextures=Collections.emptyMap();
    public void setNativeTextures(Map<String,Map<String,DragonQuestVTextureFrames.Frame>> value){nativeTextures=value==null?Collections.emptyMap():value;}
    private Map<String,DragonQuestVLighting.Light> nativeLights=Collections.emptyMap();
    public void setNativeLights(Map<String,DragonQuestVLighting.Light> value){nativeLights=value==null?Collections.emptyMap():value;}
    private Map<String,Map<String,DragonQuestVMaterials.Value>> nativeMaterials=Collections.emptyMap();
    public void setNativeMaterials(Map<String,Map<String,DragonQuestVMaterials.Value>> value){nativeMaterials=value==null?Collections.emptyMap():value;}
    private static final long TEXTURE_CACHE_BYTES=32L*1024*1024;
    private static final class Texture{final int id,width,height;final long bytes;Texture(int id,long bytes,int width,int height){this.id=id;this.bytes=bytes;this.width=width;this.height=height;}}
    private final LinkedHashMap<String,Texture> textureCache=new LinkedHashMap<>(32,.75f,true);
    private long textureBytes;private int textureLoads,textureHits;
    private final float[] model=new float[16],combined=new float[16];
    private static final class Draw {
        DragonQuestVScene.Mesh mesh;DragonQuestVScene.Part part;int vertices,indices,texture,width,height,dynamicTexture;DragonQuestVTextureFrames.Frame frame;DragonQuestVScene.Palette paletteSpec;DragonQuestVPaletteIndices palette;java.nio.ByteBuffer pixels;boolean additive,subtractive,framebufferOnly;java.nio.FloatBuffer animated;float[] weights;
    }
    private static final class Resources {
        DragonQuestVScene scene;Textures loader;final List<Draw> draws=new ArrayList<>();final Map<String,Integer> textures=new HashMap<>();
        void delete(){
            for(Draw d:draws){GLES20.glDeleteBuffers(2,new int[]{d.vertices,d.indices},0);if(d.dynamicTexture!=0)GLES20.glDeleteTextures(1,new int[]{d.dynamicTexture},0);}
            draws.clear();textures.clear();
        }
    }
    private static int shader(int type,String code){
        int shader=GLES20.glCreateShader(type);GLES20.glShaderSource(shader,code);GLES20.glCompileShader(shader);int[] ok=new int[1];GLES20.glGetShaderiv(shader,GLES20.GL_COMPILE_STATUS,ok,0);
        if(ok[0]==0){String error=GLES20.glGetShaderInfoLog(shader);GLES20.glDeleteShader(shader);throw new IllegalStateException(error);}return shader;
    }
    public void initialize(){
        int vs=shader(GLES20.GL_VERTEX_SHADER,VERTEX),fs=shader(GLES20.GL_FRAGMENT_SHADER,FRAGMENT);
        program=GLES20.glCreateProgram();GLES20.glAttachShader(program,vs);GLES20.glAttachShader(program,fs);
        GLES20.glBindAttribLocation(program,0,"aPosition");GLES20.glBindAttribLocation(program,1,"aUV");GLES20.glBindAttribLocation(program,2,"aColor");GLES20.glBindAttribLocation(program,3,"aNormal");GLES20.glLinkProgram(program);GLES20.glDeleteShader(vs);GLES20.glDeleteShader(fs);
        int[] ok=new int[1];GLES20.glGetProgramiv(program,GLES20.GL_LINK_STATUS,ok,0);if(ok[0]==0)throw new IllegalStateException(GLES20.glGetProgramInfoLog(program));
        baseActive=GLES20.glGetUniformLocation(program,"uBaseActive");baseDirections=GLES20.glGetUniformLocation(program,"uBaseDirections");baseColors=GLES20.glGetUniformLocation(program,"uBaseColors");baseAmbient=GLES20.glGetUniformLocation(program,"uBaseAmbient");ambient=GLES20.glGetUniformLocation(program,"uAmbient");emission=GLES20.glGetUniformLocation(program,"uEmission");
        lightPosition=GLES20.glGetUniformLocation(program,"uLightPosition");lightDirection=GLES20.glGetUniformLocation(program,"uLightDirection");lightColor=GLES20.glGetUniformLocation(program,"uLightColor");lightFalloff=GLES20.glGetUniformLocation(program,"uLightFalloff");lightCone=GLES20.glGetUniformLocation(program,"uLightCone");lightScale=GLES20.glGetUniformLocation(program,"uLightScale");diffuse=GLES20.glGetUniformLocation(program,"uDiffuse");materialAlpha=GLES20.glGetUniformLocation(program,"uAlpha");uvOffset=GLES20.glGetUniformLocation(program,"uUV");matrix=GLES20.glGetUniformLocation(program,"uMatrix");textured=GLES20.glGetUniformLocation(program,"uTextured");alphaMinimum=GLES20.glGetUniformLocation(program,"uAlphaMinimum");
    }
    private int texture(String key,Textures loader)throws IOException{
        Texture cached=textureCache.get(key);if(cached!=null){textureHits++;return cached.id;}
        Bitmap image=loader.load(key);if(image==null)throw new IOException("Native texture unavailable");int[] name=new int[1];GLES20.glGenTextures(1,name,0);
        try{GLES20.glBindTexture(GLES20.GL_TEXTURE_2D,name[0]);GLES20.glTexParameteri(GLES20.GL_TEXTURE_2D,GLES20.GL_TEXTURE_MIN_FILTER,GLES20.GL_LINEAR);GLES20.glTexParameteri(GLES20.GL_TEXTURE_2D,GLES20.GL_TEXTURE_MAG_FILTER,GLES20.GL_LINEAR);GLES20.glTexParameteri(GLES20.GL_TEXTURE_2D,GLES20.GL_TEXTURE_WRAP_S,GLES20.GL_REPEAT);GLES20.glTexParameteri(GLES20.GL_TEXTURE_2D,GLES20.GL_TEXTURE_WRAP_T,GLES20.GL_REPEAT);GLUtils.texImage2D(GLES20.GL_TEXTURE_2D,0,image,0);long bytes=(long)image.getWidth()*image.getHeight()*4;textureCache.put(key,new Texture(name[0],bytes,image.getWidth(),image.getHeight()));textureBytes+=bytes;textureLoads++;return name[0];}
        catch(RuntimeException error){GLES20.glDeleteTextures(1,name,0);throw error;}finally{image.recycle();}
    }
    private void trimTextures(){
        Set<String> keep=resources==null?Collections.emptySet():resources.textures.keySet();Iterator<Map.Entry<String,Texture>> entries=textureCache.entrySet().iterator();while(textureBytes>TEXTURE_CACHE_BYTES&&entries.hasNext()){Map.Entry<String,Texture> entry=entries.next();if(keep.contains(entry.getKey()))continue;GLES20.glDeleteTextures(1,new int[]{entry.getValue().id},0);textureBytes-=entry.getValue().bytes;entries.remove();}
    }
    public void upload(DragonQuestVScene scene,Textures loader)throws IOException {
        if(resources!=null&&resources.scene==scene)return;Resources next=new Resources();next.scene=scene;next.loader=loader;Set<String> previousTextures=new HashSet<>(textureCache.keySet());
        try{
            for(DragonQuestVScene.Mesh mesh:scene.meshes)for(DragonQuestVScene.Part part:mesh.parts){
                int texture=0;
                if(!part.texture.isEmpty()){
                    Integer cached=next.textures.get(part.texture);
                    if(cached==null){texture=texture(part.texture,loader);next.textures.put(part.texture,texture);}else texture=cached;
                }
                int[] names=new int[2];GLES20.glGenBuffers(2,names,0);Draw draw=new Draw();draw.mesh=mesh;draw.part=part;draw.additive=scene.isAdditive(mesh,part);draw.subtractive=scene.isSubtractive(mesh,part);draw.framebufferOnly=scene.isFramebufferOnly(mesh,part);draw.vertices=names[0];draw.indices=names[1];draw.texture=texture;draw.paletteSpec=scene.palette(mesh,part);if(texture!=0){Texture original=textureCache.get(part.texture);draw.width=original.width;draw.height=original.height;}next.draws.add(draw);
                GLES20.glBindBuffer(GLES20.GL_ARRAY_BUFFER,draw.vertices);GLES20.glBufferData(GLES20.GL_ARRAY_BUFFER,part.vertexCount*48,part.vertices(),GLES20.GL_STATIC_DRAW);
                GLES20.glBindBuffer(GLES20.GL_ELEMENT_ARRAY_BUFFER,draw.indices);GLES20.glBufferData(GLES20.GL_ELEMENT_ARRAY_BUFFER,part.indexCount*2,part.indices(),GLES20.GL_STATIC_DRAW);
            }
            if(GLES20.glGetError()!=GLES20.GL_NO_ERROR)throw new IOException("Native geometry upload failed");
            Resources previous=resources;resources=next;if(previous!=null)previous.delete();trimTextures();
        }catch(IOException|RuntimeException error){next.delete();Iterator<Map.Entry<String,Texture>> created=textureCache.entrySet().iterator();while(created.hasNext()){Map.Entry<String,Texture> entry=created.next();if(!previousTextures.contains(entry.getKey())){GLES20.glDeleteTextures(1,new int[]{entry.getValue().id},0);textureBytes-=entry.getValue().bytes;created.remove();}}trimTextures();throw error;}
        finally{GLES20.glBindBuffer(GLES20.GL_ARRAY_BUFFER,0);GLES20.glBindBuffer(GLES20.GL_ELEMENT_ARRAY_BUFFER,0);}
    }
    public static void model(float[] pose,float[] out){
        float x=-pose[3],y=-pose[4],z=-pose[5],w=pose[6];
        Arrays.fill(out,0);out[0]=(1-2*(y*y+z*z))*pose[0];out[1]=2*(x*y+z*w)*pose[0];out[2]=2*(x*z-y*w)*pose[0];
        out[4]=2*(x*y-z*w)*pose[1];out[5]=(1-2*(x*x+z*z))*pose[1];out[6]=2*(y*z+x*w)*pose[1];
        out[8]=2*(x*z+y*w)*pose[2];out[9]=2*(y*z-x*w)*pose[2];out[10]=(1-2*(x*x+y*y))*pose[2];
        out[12]=pose[7];out[13]=pose[8];out[14]=pose[9];out[15]=1;
    }
    public void setFaceCulling(int frontFace){
        if(frontFace!=0&&frontFace!=GLES20.GL_CCW&&frontFace!=GLES20.GL_CW)throw new IllegalArgumentException("Native winding mode");
        faceMode=frontFace;
    }
    public void draw(float[] projection,long tick,int width,int height){drawBase(projection,tick,width,height);drawEffects(projection,tick,width,height);}
    public void drawBase(float[] projection,long tick,int width,int height){
        GLES20.glViewport(0,0,width,height);GLES20.glDepthMask(true);GLES20.glClearColor(0,0,0,1);GLES20.glClear(GLES20.GL_COLOR_BUFFER_BIT|GLES20.GL_DEPTH_BUFFER_BIT);drawLayer(projection,tick,false);
    }
    public void drawAdditionalBase(float[] projection,long tick,int width,int height){GLES20.glViewport(0,0,width,height);drawLayer(projection,tick,false);}
    public void drawEffects(float[] projection,long tick,int width,int height){GLES20.glViewport(0,0,width,height);drawLayer(projection,tick,true);}
    private void drawLayer(float[] projection,long tick,boolean effects){
        if(resources==null)return;GLES20.glDepthMask(!effects);GLES20.glUseProgram(program);GLES20.glEnable(GLES20.GL_DEPTH_TEST);GLES20.glDepthFunc(GLES20.GL_LEQUAL);if(faceMode==0)GLES20.glDisable(GLES20.GL_CULL_FACE);else{GLES20.glEnable(GLES20.GL_CULL_FACE);GLES20.glCullFace(GLES20.GL_BACK);GLES20.glFrontFace(faceMode);}
        GLES20.glEnable(GLES20.GL_BLEND);GLES20.glBlendFunc(GLES20.GL_SRC_ALPHA,effects?GLES20.GL_ONE:GLES20.GL_ONE_MINUS_SRC_ALPHA);
        GLES20.glActiveTexture(GLES20.GL_TEXTURE0);GLES20.glUniform1i(GLES20.glGetUniformLocation(program,"uTexture"),0);for(int i=0;i<4;i++)GLES20.glEnableVertexAttribArray(i);
        DragonQuestVScene.Mesh last=null;
        for(Draw draw:resources.draws){
            if((draw.additive||draw.subtractive)!=effects||!nativeMatrices.isEmpty()&&!nativeMatrices.containsKey(draw.mesh.name))continue;
            Map<String,DragonQuestVMaterials.Value> values=nativeMaterials.get(draw.mesh.name);DragonQuestVMaterials.Value value=values==null?null:values.get(draw.part.material);if(value!=null&&value.alpha<=0.000001f)continue;GLES20.glUniform1f(materialAlpha,value==null?1:value.alpha);GLES20.glUniform2f(uvOffset,value==null?0:value.u,value==null?0:value.v);GLES20.glUniform3f(diffuse,value==null?1:value.red,value==null?1:value.green,value==null?1:value.blue);GLES20.glUniform3f(ambient,value==null?1:value.ambient[0],value==null?1:value.ambient[1],value==null?1:value.ambient[2]);GLES20.glUniform3f(emission,value==null?0:value.emission[0],value==null?0:value.emission[1],value==null?0:value.emission[2]);
            GLES20.glDepthMask(!effects&&!draw.framebufferOnly);GLES20.glUniform1f(alphaMinimum,draw.framebufferOnly?0:4f/128f);
            GLES20.glBlendEquationSeparate(draw.subtractive?GLES20.GL_FUNC_REVERSE_SUBTRACT:GLES20.GL_FUNC_ADD,GLES20.GL_FUNC_ADD);
            if(draw.subtractive)GLES20.glBlendFuncSeparate(GLES20.GL_SRC_ALPHA,GLES20.GL_ONE,GLES20.GL_ZERO,GLES20.GL_ONE);else GLES20.glBlendFunc(GLES20.GL_SRC_ALPHA,effects?GLES20.GL_ONE:GLES20.GL_ONE_MINUS_SRC_ALPHA);
            if(draw.mesh!=last){float[] live=nativeMatrices.get(draw.mesh.name);if(live!=null)System.arraycopy(live,0,model,0,16);else model(draw.mesh.pose(tick),model);Matrix.multiplyMM(combined,0,projection,0,model,0);GLES20.glUniformMatrix4fv(matrix,1,false,combined,0);DragonQuestVLighting.Light light=nativeLights.get(draw.mesh.name);if(light!=null&&light.base.active){try{float[] original=light.base.uniforms(model),directions=new float[9],colors=new float[9];for(int i=0;i<3;i++)for(int c=0;c<3;c++){directions[i*3+c]=original[i*4+c];colors[i*3+c]=original[16+i*4+c]/128;}GLES20.glUniform1f(baseActive,1);GLES20.glUniformMatrix3fv(baseDirections,1,false,directions,0);GLES20.glUniformMatrix3fv(baseColors,1,false,colors,0);GLES20.glUniform3f(baseAmbient,original[28]/128,original[29]/128,original[30]/128);}catch(IOException invalid){throw new IllegalStateException(invalid);}}else GLES20.glUniform1f(baseActive,0);if(light==null||!light.active)GLES20.glUniform4f(lightPosition,0,0,0,0);else{try{float[] nativeLight=light.uniforms(model);GLES20.glUniform4f(lightPosition,nativeLight[0],nativeLight[1],nativeLight[2],1);GLES20.glUniform4f(lightDirection,nativeLight[4],nativeLight[5],nativeLight[6],light.kind);GLES20.glUniform3f(lightColor,nativeLight[8]/128,nativeLight[9]/128,nativeLight[10]/128);GLES20.glUniform4f(lightFalloff,nativeLight[13],nativeLight[14],nativeLight[15],nativeLight[16]);GLES20.glUniform2f(lightCone,nativeLight[17],nativeLight[18]);GLES20.glUniform3f(lightScale,nativeLight[20],nativeLight[21],nativeLight[22]);}catch(IOException invalid){throw new IllegalStateException(invalid);}}last=draw.mesh;}
            int texture=draw.texture;Map<String,DragonQuestVTextureFrames.Frame> materialFrames=nativeTextures.get(draw.mesh.name);DragonQuestVTextureFrames.Frame frame=materialFrames==null?null:materialFrames.get(draw.part.material);
            if(frame!=null&&draw.paletteSpec!=null){
                if(texture==0)throw new IllegalStateException("Native palette texture missing");if(draw.palette==null){try{draw.palette=resources.loader.palette(draw.paletteSpec.index);}catch(IOException unavailable){throw new IllegalStateException(unavailable);}if(draw.palette.width!=draw.width||draw.palette.height!=draw.height||draw.palette.colors!=draw.paletteSpec.colors)throw new IllegalStateException("Native indexed texture dimensions");}
                if(draw.dynamicTexture==0){int[] name=new int[1];GLES20.glGenTextures(1,name,0);draw.dynamicTexture=name[0];GLES20.glBindTexture(GLES20.GL_TEXTURE_2D,draw.dynamicTexture);GLES20.glTexParameteri(GLES20.GL_TEXTURE_2D,GLES20.GL_TEXTURE_MIN_FILTER,GLES20.GL_LINEAR);GLES20.glTexParameteri(GLES20.GL_TEXTURE_2D,GLES20.GL_TEXTURE_MAG_FILTER,GLES20.GL_LINEAR);GLES20.glTexParameteri(GLES20.GL_TEXTURE_2D,GLES20.GL_TEXTURE_WRAP_S,GLES20.GL_REPEAT);GLES20.glTexParameteri(GLES20.GL_TEXTURE_2D,GLES20.GL_TEXTURE_WRAP_T,GLES20.GL_REPEAT);draw.pixels=java.nio.ByteBuffer.allocateDirect(draw.width*draw.height*4);draw.palette.rgba(frame,draw.pixels);GLES20.glTexImage2D(GLES20.GL_TEXTURE_2D,0,GLES20.GL_RGBA,draw.width,draw.height,0,GLES20.GL_RGBA,GLES20.GL_UNSIGNED_BYTE,draw.pixels);draw.frame=frame;}
                else if(draw.frame!=frame){draw.palette.rgba(frame,draw.pixels);GLES20.glBindTexture(GLES20.GL_TEXTURE_2D,draw.dynamicTexture);GLES20.glTexSubImage2D(GLES20.GL_TEXTURE_2D,0,0,0,draw.width,draw.height,GLES20.GL_RGBA,GLES20.GL_UNSIGNED_BYTE,draw.pixels);draw.frame=frame;}
                texture=draw.dynamicTexture;
            }
            GLES20.glUniform1f(textured,texture==0?0:1);GLES20.glBindTexture(GLES20.GL_TEXTURE_2D,texture);
            GLES20.glBindBuffer(GLES20.GL_ARRAY_BUFFER,draw.vertices);
            if(draw.part.auxiliaryPackets>0){float[] weights=nativeWeights.get(draw.mesh.name);if(!Arrays.equals(weights,draw.weights)){
                if(draw.animated==null)draw.animated=java.nio.ByteBuffer.allocateDirect(draw.part.vertexCount*48).order(java.nio.ByteOrder.nativeOrder()).asFloatBuffer();
                GLES20.glBufferSubData(GLES20.GL_ARRAY_BUFFER,0,draw.part.vertexCount*48,draw.part.vertices(weights,draw.animated));draw.weights=weights==null?null:weights.clone();
            }}
            GLES20.glVertexAttribPointer(3,3,GLES20.GL_FLOAT,false,48,12);GLES20.glVertexAttribPointer(0,3,GLES20.GL_FLOAT,false,48,0);GLES20.glVertexAttribPointer(1,2,GLES20.GL_FLOAT,false,48,24);GLES20.glVertexAttribPointer(2,4,GLES20.GL_FLOAT,false,48,32);
            GLES20.glBindBuffer(GLES20.GL_ELEMENT_ARRAY_BUFFER,draw.indices);GLES20.glDrawElements(GLES20.GL_TRIANGLES,draw.part.indexCount,GLES20.GL_UNSIGNED_SHORT,0);
        }
        GLES20.glBindBuffer(GLES20.GL_ARRAY_BUFFER,0);GLES20.glBindBuffer(GLES20.GL_ELEMENT_ARRAY_BUFFER,0);for(int i=0;i<4;i++)GLES20.glDisableVertexAttribArray(i);GLES20.glDisable(GLES20.GL_BLEND);GLES20.glBlendEquation(GLES20.GL_FUNC_ADD);GLES20.glDepthMask(true);
    }
    @Override public void close(){if(resources!=null)resources.delete();resources=null;for(Texture texture:textureCache.values())GLES20.glDeleteTextures(1,new int[]{texture.id},0);textureCache.clear();textureBytes=0;if(program!=0)GLES20.glDeleteProgram(program);program=0;}
}
