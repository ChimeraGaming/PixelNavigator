package com.chimeragaming.pixelnavigator.games.dragonquestiv;

import android.graphics.Bitmap;
import android.opengl.GLES20;
import android.opengl.GLUtils;
import java.nio.*;
import java.util.*;

/** Textured original geometry projected with the game's current camera matrix. */
final class DragonQuestIVScenePainter {
    static final int[] OFFSETS={0,3,6,8},SIZES={3,3,2,3};
    static final String VERTEX="attribute vec3 aPosition;attribute vec3 aAnchor;attribute vec2 aUV;attribute vec3 aColor;uniform mat4 uProjection;uniform vec2 uRight;uniform float uBillboard;uniform float uVertical;uniform float uBias;varying vec2 vUV;varying vec3 vColor;void main(){vec3 p=aPosition;if(uBillboard>0.5)p=aAnchor+vec3(aPosition.x*uRight.x-aPosition.z*uRight.y,aPosition.y*(abs(aPosition.z)<0.001?uVertical:1.0),aPosition.x*uRight.y+aPosition.z*uRight.x);gl_Position=uProjection*vec4(p,1.0);gl_Position.z+=uBias;vUV=aUV;vColor=aColor;}";
    static final String FRAGMENT="precision highp float;uniform sampler2D uTexture;uniform float uColorScale;uniform float uPass;uniform float uRawTexture;uniform float uForegroundScale;varying vec2 vUV;varying vec3 vColor;void main(){vec4 c=texture2D(uTexture,fract(vUV));if(c.a<0.001)discard;if(uPass>0.5&&uPass<1.5&&c.a<0.75)discard;if(uPass>1.5&&uPass<2.5&&c.a>0.75)discard;vec3 color=c.rgb*(uRawTexture>0.5?vec3(1.0):vColor*uColorScale);gl_FragColor=vec4(color*uForegroundScale,1.0);}";
    int program,projection,right,billboard,vertical,bias,colorScale,pass,rawTexture,foregroundScale,white,width,height;DragonQuestIVScene loaded;int[] textures,buffers;
    final Map<String,Integer> effectTextures=new HashMap<>();final Map<Integer,Integer> texturePhases=new HashMap<>();volatile int nativeTextureUpdates;volatile int nativeEffectQuads;volatile int nativeTileQuads;
    final IdentityHashMap<Bitmap,Integer> sprites=new IdentityHashMap<>();
    final FloatBuffer actorVertices=DragonQuestIVScene.direct(6*11*4).asFloatBuffer();
    volatile Projection lastProjection;float billboardVertical=1;
    void initialize(){
        int vertex=shader(GLES20.GL_VERTEX_SHADER,VERTEX),fragment=shader(GLES20.GL_FRAGMENT_SHADER,FRAGMENT);program=GLES20.glCreateProgram();GLES20.glAttachShader(program,vertex);GLES20.glAttachShader(program,fragment);
        String[] attributes={"aPosition","aAnchor","aUV","aColor"};for(int i=0;i<4;i++)GLES20.glBindAttribLocation(program,i,attributes[i]);GLES20.glLinkProgram(program);int[] ok=new int[1];GLES20.glGetProgramiv(program,GLES20.GL_LINK_STATUS,ok,0);if(ok[0]==0)throw new IllegalStateException(GLES20.glGetProgramInfoLog(program));
        GLES20.glDeleteShader(vertex);GLES20.glDeleteShader(fragment);projection=GLES20.glGetUniformLocation(program,"uProjection");right=GLES20.glGetUniformLocation(program,"uRight");billboard=GLES20.glGetUniformLocation(program,"uBillboard");vertical=GLES20.glGetUniformLocation(program,"uVertical");bias=GLES20.glGetUniformLocation(program,"uBias");colorScale=GLES20.glGetUniformLocation(program,"uColorScale");pass=GLES20.glGetUniformLocation(program,"uPass");rawTexture=GLES20.glGetUniformLocation(program,"uRawTexture");foregroundScale=GLES20.glGetUniformLocation(program,"uForegroundScale");
        loaded=null;textures=buffers=null;sprites.clear();effectTextures.clear();ByteBuffer rgba=DragonQuestIVScene.direct(4);rgba.put(new byte[]{-1,-1,-1,-1}).position(0);white=texture(1,1,rgba);
        GLES20.glDisable(GLES20.GL_CULL_FACE);GLES20.glEnable(GLES20.GL_DEPTH_TEST);GLES20.glDepthFunc(GLES20.GL_LEQUAL);GLES20.glClearColor(0,0,0,1);
    }
    static int shader(int type,String source){int shader=GLES20.glCreateShader(type);GLES20.glShaderSource(shader,source);GLES20.glCompileShader(shader);int[] ok=new int[1];GLES20.glGetShaderiv(shader,GLES20.GL_COMPILE_STATUS,ok,0);if(ok[0]==0)throw new IllegalStateException(GLES20.glGetShaderInfoLog(shader));return shader;}
    static int texture(int width,int height,Buffer rgba){int[] id=new int[1];GLES20.glGenTextures(1,id,0);GLES20.glBindTexture(GLES20.GL_TEXTURE_2D,id[0]);parameters();GLES20.glTexImage2D(GLES20.GL_TEXTURE_2D,0,GLES20.GL_RGBA,width,height,0,GLES20.GL_RGBA,GLES20.GL_UNSIGNED_BYTE,rgba);return id[0];}
    static void parameters(){GLES20.glTexParameteri(GLES20.GL_TEXTURE_2D,GLES20.GL_TEXTURE_MIN_FILTER,GLES20.GL_NEAREST);GLES20.glTexParameteri(GLES20.GL_TEXTURE_2D,GLES20.GL_TEXTURE_MAG_FILTER,GLES20.GL_NEAREST);GLES20.glTexParameteri(GLES20.GL_TEXTURE_2D,GLES20.GL_TEXTURE_WRAP_S,GLES20.GL_CLAMP_TO_EDGE);GLES20.glTexParameteri(GLES20.GL_TEXTURE_2D,GLES20.GL_TEXTURE_WRAP_T,GLES20.GL_CLAMP_TO_EDGE);}
    void upload(DragonQuestIVScene scene){
        if(loaded==scene)return;for(int id:effectTextures.values())GLES20.glDeleteTextures(1,new int[]{id},0);effectTextures.clear();texturePhases.clear();if(textures!=null)GLES20.glDeleteTextures(textures.length,textures,0);if(buffers!=null)GLES20.glDeleteBuffers(buffers.length,buffers,0);for(int id:sprites.values())GLES20.glDeleteTextures(1,new int[]{id},0);sprites.clear();
        textures=new int[scene.textures.length];for(int i=0;i<textures.length;i++){DragonQuestIVScene.Texture texture=scene.textures[i];texture.rgba.position(0);textures[i]=texture(texture.width,texture.height,texture.rgba);}
        if(scene.effects!=null)for(Map.Entry<String,Bitmap> entry:scene.effects.textures.entrySet()){int[] id=new int[1];GLES20.glGenTextures(1,id,0);GLES20.glBindTexture(GLES20.GL_TEXTURE_2D,id[0]);parameters();GLUtils.texImage2D(GLES20.GL_TEXTURE_2D,0,entry.getValue(),0);effectTextures.put(entry.getKey(),id[0]);}
        buffers=new int[scene.groups.length];GLES20.glGenBuffers(buffers.length,buffers,0);for(int i=0;i<buffers.length;i++){DragonQuestIVScene.Group group=scene.groups[i];group.vertices.position(0);GLES20.glBindBuffer(GLES20.GL_ARRAY_BUFFER,buffers[i]);GLES20.glBufferData(GLES20.GL_ARRAY_BUFFER,group.count*44,group.vertices,GLES20.GL_STATIC_DRAW);}GLES20.glBindBuffer(GLES20.GL_ARRAY_BUFFER,0);if(GLES20.glGetError()!=GLES20.GL_NO_ERROR)throw new IllegalStateException("Native scene upload failed");loaded=scene;
    }
    void draw(DragonQuestIVScene scene,DragonQuestIVState.Snapshot state,List<Actor> actors,int width,int height,float zoom,float dragX,float dragY,boolean following){
        this.width=width;this.height=height;GLES20.glDepthMask(true);GLES20.glDisable(GLES20.GL_BLEND);GLES20.glViewport(0,0,width,height);GLES20.glClear(GLES20.GL_COLOR_BUFFER_BIT|GLES20.GL_DEPTH_BUFFER_BIT);if(width<1||height<1||state.camera==null)return;
        upload(scene);if(scene.facePolicy!=null)scene.facePolicy.update(state.camera.rotation);updateTextureCycles(scene,state);billboardVertical=scene.world?1/Math.max(.01f,Math.abs(state.camera.rotation[4])):1;Projection view=new Projection(scene,state,width,height,zoom,dragX,dragY,following);lastProjection=view;
        GLES20.glUseProgram(program);GLES20.glActiveTexture(GLES20.GL_TEXTURE0);GLES20.glUniform1i(GLES20.glGetUniformLocation(program,"uTexture"),0);GLES20.glUniformMatrix4fv(projection,1,false,view.matrix,0);GLES20.glUniform2f(right,view.rightX,view.rightZ);GLES20.glUniform1f(bias,0);
        for(int i=0;i<4;i++)GLES20.glEnableVertexAttribArray(i);
        nativeTileQuads=0;drawTiles(scene,state,false);GLES20.glUniformMatrix4fv(projection,1,false,view.matrix,0);GLES20.glUniform1f(foregroundScale,1);
        for(int i=0;i<scene.groups.length;i++){
            DragonQuestIVScene.Group group=scene.groups[i];
            if(group.blend>=0&&group.texture<0)continue;
            GLES20.glUniform1f(pass,group.blend<0?0:1);drawGroup(scene,i);
        }
        GLES20.glBindBuffer(GLES20.GL_ARRAY_BUFFER,0);GLES20.glUniform1f(billboard,1);GLES20.glUniform1f(vertical,1);GLES20.glUniform1f(bias,-.00001f);GLES20.glUniform1f(colorScale,1);GLES20.glUniform1f(pass,0);GLES20.glUniform1f(rawTexture,0);
        for(Actor actor:actors){
            if(actor.nativeActor.hidden)continue;
            if(actor.nativeActor.y<scene.bounds[1]-3000||actor.nativeActor.y>scene.bounds[4]+3000)continue;
            Integer id=sprites.get(actor.image);if(id==null){int[] name=new int[1];GLES20.glGenTextures(1,name,0);id=name[0];GLES20.glBindTexture(GLES20.GL_TEXTURE_2D,id);parameters();GLUtils.texImage2D(GLES20.GL_TEXTURE_2D,0,actor.image,0);sprites.put(actor.image,id);}
            float x=actor.nativeActor.x,y=actor.nativeActor.y,z=actor.nativeActor.z;
            int[] frame=actor.frame;float sx=actor.nativeActor.scaleX/4096f,sy=actor.nativeActor.scaleY/4096f;
            if(scene.world&&actor.nativeActor.slot==0){float vertical=Math.max(.01f,Math.abs(state.camera.rotation[4]));sy/=vertical;float pixels=frame[7]*sy*view.scale*vertical;float enlargement=Math.max(1,Math.max(24,Math.min(width,height)*.03f)/Math.max(.001f,pixels));sx*=enlargement;sy*=enlargement;}
            float left=frame[4]*sx,top=frame[5]*sy,r=left+frame[6]*sx,bottom=top+frame[7]*sy;
            float u=frame[0]/(float)actor.image.getWidth(),v=frame[1]/(float)actor.image.getHeight(),u2=(frame[0]+frame[2])/(float)actor.image.getWidth(),v2=(frame[1]+frame[3])/(float)actor.image.getHeight();
            actorVertices.clear();
            if(!scene.world&&actor.nativeActor.viewRotation!=null){
                float[] points=DragonQuestIVActorPose.vertices(actor.nativeActor,state.camera,frame);
                for(int corner:new int[]{0,1,2,1,3,2})actorVertices.put(points[corner*3]).put(points[corner*3+1]).put(points[corner*3+2]).put(0).put(0).put(0).put((corner&1)==0?u:u2).put((corner&2)==0?v:v2).put(1).put(1).put(1);
                GLES20.glUniform1f(billboard,0);GLES20.glUniformMatrix4fv(projection,1,false,view.nativeViewMatrix,0);
            }else{
                vertex(left,top,x,y,z,u,v);vertex(r,top,x,y,z,u2,v);vertex(left,bottom,x,y,z,u,v2);vertex(r,top,x,y,z,u2,v);vertex(r,bottom,x,y,z,u2,v2);vertex(left,bottom,x,y,z,u,v2);
                GLES20.glUniform1f(billboard,1);GLES20.glUniformMatrix4fv(projection,1,false,view.matrix,0);
            }actorVertices.position(0);
            for(int i=0;i<4;i++){actorVertices.position(OFFSETS[i]);GLES20.glVertexAttribPointer(i,SIZES[i],GLES20.GL_FLOAT,false,44,actorVertices);}GLES20.glBindTexture(GLES20.GL_TEXTURE_2D,id);GLES20.glDrawArrays(GLES20.GL_TRIANGLES,0,6);
        }
        nativeEffectQuads=0;drawEffects(scene,state,view,false);GLES20.glUniformMatrix4fv(projection,1,false,view.matrix,0);
        // Only texels marked STP by the original palette use the primitive's blend mode.
        GLES20.glUniform1f(bias,0);GLES20.glDepthMask(false);GLES20.glEnable(GLES20.GL_BLEND);
        GLES20.glBlendColor(.5f,.5f,.5f,.5f);
        for(int i=0;i<scene.groups.length;i++){
            DragonQuestIVScene.Group group=scene.groups[i];if(group.blend<0)continue;
            GLES20.glUniform1f(pass,group.texture<0?3:2);
            GLES20.glBlendEquationSeparate(group.blend==2?GLES20.GL_FUNC_REVERSE_SUBTRACT:GLES20.GL_FUNC_ADD,GLES20.GL_FUNC_ADD);
            GLES20.glBlendFuncSeparate(GLES20.GL_ONE,group.blend==0?GLES20.GL_CONSTANT_COLOR:GLES20.GL_ONE,GLES20.GL_ZERO,GLES20.GL_ONE);
            GLES20.glUniform1f(foregroundScale,group.blend==0?.5f:group.blend==3?.25f:1);
            drawGroup(scene,i);
        }
        drawEffects(scene,state,view,true);drawTiles(scene,state,true);
        GLES20.glDisable(GLES20.GL_BLEND);GLES20.glBlendEquation(GLES20.GL_FUNC_ADD);GLES20.glDepthMask(true);GLES20.glBindBuffer(GLES20.GL_ARRAY_BUFFER,0);
        for(int i=0;i<4;i++)GLES20.glDisableVertexAttribArray(i);GLES20.glBindTexture(GLES20.GL_TEXTURE_2D,0);
    }
    void drawTiles(DragonQuestIVScene scene,DragonQuestIVState.Snapshot state,boolean front){
        if(scene.tiles==null||state.tiles.isEmpty())return;float[] identity={1,0,0,0,0,1,0,0,0,0,1,0,0,0,0,1};GLES20.glUniformMatrix4fv(projection,1,false,identity,0);GLES20.glUniform1f(billboard,0);GLES20.glUniform1f(bias,0);GLES20.glUniform1f(colorScale,1);GLES20.glUniform1f(rawTexture,1);GLES20.glUniform1f(foregroundScale,1);GLES20.glDisable(GLES20.GL_DEPTH_TEST);GLES20.glDepthMask(false);GLES20.glDisable(GLES20.GL_BLEND);GLES20.glBindBuffer(GLES20.GL_ARRAY_BUFFER,0);
        for(DragonQuestIVTileFrame object:state.tiles){if((object.foreground!=0)!=front)continue;DragonQuestIVTileAssets.Definition d=scene.tiles.definitions.get(object.instance);if(d==null||!d.matches(object))continue;Bitmap image=scene.tiles.textures.get(d.texture);if(image==null)throw new IllegalStateException("Native tile atlas missing");String key="tile"+d.texture;Integer texture=effectTextures.get(key);if(texture==null){int[] id=new int[1];GLES20.glGenTextures(1,id,0);texture=id[0];GLES20.glBindTexture(GLES20.GL_TEXTURE_2D,texture);parameters();GLUtils.texImage2D(GLES20.GL_TEXTURE_2D,0,image,0);effectTextures.put(key,texture);}GLES20.glBindTexture(GLES20.GL_TEXTURE_2D,texture);
            try{for(DragonQuestIVTileFrame.Quad q:object.quads(d.tilePixels,state.camera.projection)){int cell=d.cell(q.column,q.row);if(d.blank[cell])continue;float u=(cell%d.columns*d.tilePixels)/(float)image.getWidth(),v=(cell/d.columns*d.tilePixels)/(float)image.getHeight(),u2=u+d.tilePixels/(float)image.getWidth(),v2=v+d.tilePixels/(float)image.getHeight();actorVertices.clear();for(int corner:new int[]{0,1,2,1,3,2}){float yy=((corner&2)==0)^q.flipY?v:v2;actorVertices.put(q.points[corner*2]/128-1).put(1-q.points[corner*2+1]/112).put(0).put(0).put(0).put(0).put((corner&1)==0?u:u2).put(yy).put(1).put(1).put(1);}actorVertices.position(0);for(int i=0;i<4;i++){actorVertices.position(OFFSETS[i]);GLES20.glVertexAttribPointer(i,SIZES[i],GLES20.GL_FLOAT,false,44,actorVertices);}boolean semi=(object.flags&2)!=0;GLES20.glUniform1f(pass,semi?1:0);GLES20.glDrawArrays(GLES20.GL_TRIANGLES,0,6);if(semi){int mode=d.blend[cell];GLES20.glEnable(GLES20.GL_BLEND);GLES20.glBlendColor(.5f,.5f,.5f,.5f);GLES20.glUniform1f(pass,2);GLES20.glUniform1f(foregroundScale,mode==0?.5f:mode==3?.25f:1);GLES20.glBlendEquationSeparate(mode==2?GLES20.GL_FUNC_REVERSE_SUBTRACT:GLES20.GL_FUNC_ADD,GLES20.GL_FUNC_ADD);GLES20.glBlendFuncSeparate(GLES20.GL_ONE,mode==0?GLES20.GL_CONSTANT_COLOR:GLES20.GL_ONE,GLES20.GL_ZERO,GLES20.GL_ONE);GLES20.glDrawArrays(GLES20.GL_TRIANGLES,0,6);GLES20.glDisable(GLES20.GL_BLEND);GLES20.glUniform1f(foregroundScale,1);}nativeTileQuads++;}}
            catch(java.io.IOException invalid){throw new IllegalStateException(invalid);}
        }GLES20.glEnable(GLES20.GL_DEPTH_TEST);GLES20.glDepthMask(true);GLES20.glDisable(GLES20.GL_BLEND);GLES20.glBlendEquation(GLES20.GL_FUNC_ADD);GLES20.glUniform1f(rawTexture,0);GLES20.glUniform1f(foregroundScale,1);
    }
    void updateTextureCycles(DragonQuestIVScene scene,DragonQuestIVState.Snapshot state){
        nativeTextureUpdates=0;if(scene.textureCycles==null||state.textureSource==0)return;for(DragonQuestIVTextureCycles.Update update:scene.textureCycles.updates(state.textureFrames,state.textureSource,texturePhases)){Integer id;if(update.target.startsWith("f"))id=effectTextures.get(update.target.substring(1));else{int target=Integer.parseInt(update.target);id=target<textures.length?textures[target]:null;}if(id==null)throw new IllegalStateException("Native texture update target");GLES20.glBindTexture(GLES20.GL_TEXTURE_2D,id);GLES20.glTexSubImage2D(GLES20.GL_TEXTURE_2D,0,update.x,update.y,update.width,update.height,GLES20.GL_RGBA,GLES20.GL_UNSIGNED_BYTE,update.rgba);nativeTextureUpdates++;}
    }
    void drawEffects(DragonQuestIVScene scene,DragonQuestIVState.Snapshot state,Projection view,boolean translucent){
        DragonQuestIVEffectAssets.Source source=scene.effects;if(source==null||state.effectSource==0||state.effects.isEmpty())return;
        GLES20.glUniformMatrix4fv(projection,1,false,view.nativeViewMatrix,0);GLES20.glUniform1f(billboard,0);GLES20.glUniform1f(vertical,1);GLES20.glUniform1f(bias,0);GLES20.glUniform1f(rawTexture,0);GLES20.glUniform1f(colorScale,1);GLES20.glBindBuffer(GLES20.GL_ARRAY_BUFFER,0);GLES20.glDepthMask(!translucent);if(translucent)GLES20.glEnable(GLES20.GL_BLEND);else GLES20.glDisable(GLES20.GL_BLEND);
        for(DragonQuestIVEffectFrame object:state.effects){long offset=object.header-state.effectSource;if(offset<0||offset>2097152)continue;DragonQuestIVEffectAssets.Definition definition=source.definitions.get((int)offset);if(definition==null||object.phase>=definition.frames.length||object.frameTable!=state.effectSource+definition.table)continue;
            DragonQuestIVEffectAssets.Frame frame=definition.frames[object.phase];Integer texture=effectTextures.get(definition.texture);if(texture==null){Bitmap image=source.textures.get(definition.texture);if(image==null)continue;int[] id=new int[1];GLES20.glGenTextures(1,id,0);texture=id[0];GLES20.glBindTexture(GLES20.GL_TEXTURE_2D,texture);parameters();GLUtils.texImage2D(GLES20.GL_TEXTURE_2D,0,image,0);effectTextures.put(definition.texture,texture);}Bitmap image=source.textures.get(definition.texture);GLES20.glBindTexture(GLES20.GL_TEXTURE_2D,texture);
            for(int at=0;at<frame.quads.length;at+=12){int flags=DragonQuestIVEffectFrame.half(frame.quads,at+6);boolean semi=(flags&0x2000)!=0;if(translucent&&!semi)continue;int blend=flags>>>14;
                GLES20.glUniform1f(pass,translucent?2:semi?1:0);GLES20.glUniform1f(foregroundScale,translucent?(blend==0?.5f:blend==3?.25f:1):1);
                if(translucent){GLES20.glBlendEquationSeparate(blend==2?GLES20.GL_FUNC_REVERSE_SUBTRACT:GLES20.GL_FUNC_ADD,GLES20.GL_FUNC_ADD);GLES20.glBlendFuncSeparate(GLES20.GL_ONE,blend==0?GLES20.GL_CONSTANT_COLOR:GLES20.GL_ONE,GLES20.GL_ZERO,GLES20.GL_ONE);}
                try{int[] quad=DragonQuestIVEffectFrame.quad(frame.quads,at,frame.x,frame.y,object.inset);float[] points=object.vertices(frame.quads,at,frame.x,frame.y,object.inset,source.trig);float u=quad[6]/(float)image.getWidth(),v=quad[7]/(float)image.getHeight(),u2=quad[8]/(float)image.getWidth(),v2=quad[9]/(float)image.getHeight();actorVertices.clear();int[] order={0,1,2,1,3,2};for(int corner:order)actorVertices.put(points[corner*3]).put(points[corner*3+1]).put(points[corner*3+2]).put(0).put(0).put(0).put((corner&1)==0?u:u2).put((corner&2)==0?v:v2).put(1).put(1).put(1);actorVertices.position(0);for(int i=0;i<4;i++){actorVertices.position(OFFSETS[i]);GLES20.glVertexAttribPointer(i,SIZES[i],GLES20.GL_FLOAT,false,44,actorVertices);}GLES20.glDrawArrays(GLES20.GL_TRIANGLES,0,6);if(!translucent)nativeEffectQuads++;}catch(java.io.IOException invalid){throw new IllegalStateException(invalid);}
            }
        }
    }
    void drawGroup(DragonQuestIVScene scene,int index){
        DragonQuestIVScene.Group group=scene.groups[index];GLES20.glBindBuffer(GLES20.GL_ARRAY_BUFFER,buffers[index]);
        GLES20.glVertexAttribPointer(0,3,GLES20.GL_FLOAT,false,44,0);GLES20.glVertexAttribPointer(1,3,GLES20.GL_FLOAT,false,44,12);GLES20.glVertexAttribPointer(2,2,GLES20.GL_FLOAT,false,44,24);GLES20.glVertexAttribPointer(3,3,GLES20.GL_FLOAT,false,44,32);
        GLES20.glUniform1f(billboard,group.billboard);GLES20.glUniform1f(vertical,billboardVertical);GLES20.glUniform1f(rawTexture,group.rawTexture?1:0);GLES20.glUniform1f(colorScale,group.texture<0?128f/255:1);
        GLES20.glBindTexture(GLES20.GL_TEXTURE_2D,group.texture<0?white:textures[group.texture]);
        if(scene.facePolicy==null){GLES20.glDrawArrays(GLES20.GL_TRIANGLES,0,group.count);return;}
        DragonQuestIVFacePolicy.Plan plan=scene.facePolicy.groups[index];GLES20.glBindBuffer(GLES20.GL_ELEMENT_ARRAY_BUFFER,0);
        for(DragonQuestIVFacePolicy.Chunk chunk:plan.chunks){int count=chunk.indices.remaining();if(count==0)continue;int offset=chunk.first*44;
            for(int i=0;i<4;i++)GLES20.glVertexAttribPointer(i,SIZES[i],GLES20.GL_FLOAT,false,44,offset+OFFSETS[i]*4);
            GLES20.glDrawElements(GLES20.GL_TRIANGLES,count,GLES20.GL_UNSIGNED_SHORT,chunk.indices);
        }
    }
    void vertex(float x,float y,float ax,float ay,float az,float u,float v){actorVertices.put(x).put(y).put(0).put(ax).put(ay).put(az).put(u).put(v).put(1).put(1).put(1);}
    static final class Actor{final DragonQuestIVState.Actor nativeActor;final Bitmap image;final int[] frame;Actor(DragonQuestIVState.Actor actor,DragonQuestIVAtlas.Sprite sprite){nativeActor=actor;image=sprite.image;int direction=sprite.directions==1?0:Math.floorMod(-actor.angle+2048/sprite.directions,4096)/(4096/sprite.directions);frame=sprite.frames[DragonQuestIVActorPose.frameIndex(actor,direction*4+actor.phase)];}}
    static final class Projection{
        final float[] matrix=new float[16],nativeViewMatrix=new float[16];final float scale,originX,originY,fitOriginX,fitOriginY,rightX,rightZ;
        Projection(DragonQuestIVScene scene,DragonQuestIVState.Snapshot state,int width,int height,float zoom,float dx,float dy,boolean following){
            float[] r=state.camera.rotation;float minX=Float.POSITIVE_INFINITY,minY=minX,minZ=minX,maxX=Float.NEGATIVE_INFINITY,maxY=maxX,maxZ=maxX;
            for(int mask=0;mask<8;mask++){float x=scene.bounds[(mask&1)==0?0:3],y=scene.bounds[(mask&2)==0?1:4],z=scene.bounds[(mask&4)==0?2:5];float px=r[0]*x+r[1]*y+r[2]*z,py=r[3]*x+r[4]*y+r[5]*z,pz=r[6]*x+r[7]*y+r[8]*z;minX=Math.min(minX,px);maxX=Math.max(maxX,px);minY=Math.min(minY,py);maxY=Math.max(maxY,py);minZ=Math.min(minZ,pz);maxZ=Math.max(maxZ,pz);}
            float padding=scene.world?Math.max(40,Math.min(width,height)*.04f):0;
            scale=Math.min(Math.max(1,width-2*padding)/Math.max(1,maxX-minX+160),Math.max(1,height-2*padding)/Math.max(1,maxY-minY+160))*zoom;fitOriginX=width/2f-(minX+maxX)/2*scale;fitOriginY=height/2f-(minY+maxY)/2*scale;
            DragonQuestIVState.Actor player=state.player;originX=following&&zoom>1?width/2f-(r[0]*player.x+r[1]*player.y+r[2]*player.z)*scale:fitOriginX+dx;originY=following&&zoom>1?height/2f-(r[3]*player.x+r[4]*player.y+r[5]*player.z)*scale:fitOriginY+dy;
            float depthPadding=2000;if(scene.world)depthPadding+=Math.max(40,Math.min(width,height)*.04f)*Math.abs(r[7])/(Math.max(.000001f,scale)*Math.max(.01f,Math.abs(r[4])));
            float distance=Math.max(1,maxZ-minZ+2*depthPadding),mid=(minZ+maxZ)/2;
            for(int column=0;column<3;column++){matrix[column*4]=2*scale*r[column]/width;matrix[column*4+1]=-2*scale*r[3+column]/height;matrix[column*4+2]=2*r[6+column]/distance;}
            matrix[12]=2*originX/width-1;matrix[13]=1-2*originY/height;matrix[14]=-2*mid/distance;matrix[15]=1;
            float[] camera=new float[16],inverse=new float[16];for(int row=0;row<3;row++)for(int c=0;c<3;c++)camera[c*4+row]=r[row*3+c];for(int a=0;a<3;a++)camera[12+a]=state.camera.translation[a];camera[15]=1;if(!android.opengl.Matrix.invertM(inverse,0,camera,0))throw new IllegalStateException("Native effect camera inverse");android.opengl.Matrix.multiplyMM(nativeViewMatrix,0,matrix,0,inverse,0);
            float norm=(float)Math.hypot(r[0],r[2]);rightX=norm>0?r[0]/norm:1;rightZ=norm>0?r[2]/norm:0;
        }
    }
}
