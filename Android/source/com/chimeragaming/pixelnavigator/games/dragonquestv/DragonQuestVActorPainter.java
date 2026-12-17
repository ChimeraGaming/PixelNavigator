package com.chimeragaming.pixelnavigator.games.dragonquestv;
import android.graphics.Bitmap;
import android.opengl.*;
import java.io.IOException;
import java.nio.*;
import java.util.*;

/** Draws native character skin vertices over the existing room depth buffer. */
public final class DragonQuestVActorPainter implements AutoCloseable {
 static final String VERTEX="attribute vec3 aPosition;attribute vec2 aUV;attribute vec4 aColor;uniform mat4 uMatrix;varying vec2 vUV;varying vec4 vColor;void main(){gl_Position=uMatrix*vec4(aPosition,1.0);vUV=aUV;vColor=aColor;}";
 static final String FRAGMENT="precision highp float;uniform sampler2D uTexture;uniform bool uTextured;varying vec2 vUV;varying vec4 vColor;void main(){vec4 c=(uTextured?texture2D(uTexture,vUV):vec4(1.0))*vColor;if(c.a<0.01)discard;gl_FragColor=clamp(c,0.0,1.0);}";
 static final class Draw{DragonQuestVActorModel.Part part;FloatBuffer vertices;int vertexBuffer,indexBuffer,texture;}
 final Map<DragonQuestVActorModel,List<Draw>> models=new HashMap<>();final Map<String,Integer> textures=new HashMap<>();int program,matrix;
 static int shader(int type,String source){int id=GLES20.glCreateShader(type);GLES20.glShaderSource(id,source);GLES20.glCompileShader(id);int[] good=new int[1];GLES20.glGetShaderiv(id,GLES20.GL_COMPILE_STATUS,good,0);if(good[0]==0)throw new IllegalStateException(GLES20.glGetShaderInfoLog(id));return id;}
 public void initialize(){int vertex=shader(GLES20.GL_VERTEX_SHADER,VERTEX),fragment=shader(GLES20.GL_FRAGMENT_SHADER,FRAGMENT);program=GLES20.glCreateProgram();GLES20.glAttachShader(program,vertex);GLES20.glAttachShader(program,fragment);GLES20.glBindAttribLocation(program,0,"aPosition");GLES20.glBindAttribLocation(program,1,"aUV");GLES20.glBindAttribLocation(program,2,"aColor");GLES20.glLinkProgram(program);GLES20.glDeleteShader(vertex);GLES20.glDeleteShader(fragment);int[] good=new int[1];GLES20.glGetProgramiv(program,GLES20.GL_LINK_STATUS,good,0);if(good[0]==0)throw new IllegalStateException(GLES20.glGetProgramInfoLog(program));matrix=GLES20.glGetUniformLocation(program,"uMatrix");}
 List<Draw> upload(DragonQuestVActorModel model,DragonQuestVScenePainter.Textures loader)throws IOException{
  List<Draw> found=models.get(model);if(found!=null)return found;List<Draw> created=new ArrayList<>();
  try{for(DragonQuestVActorModel.Part part:model.parts){
   Draw draw=new Draw();draw.part=part;draw.vertices=ByteBuffer.allocateDirect(part.count*36).order(ByteOrder.nativeOrder()).asFloatBuffer();int[] ids=new int[2];GLES20.glGenBuffers(2,ids,0);draw.vertexBuffer=ids[0];draw.indexBuffer=ids[1];created.add(draw);GLES20.glBindBuffer(GLES20.GL_ELEMENT_ARRAY_BUFFER,draw.indexBuffer);part.indices.position(0);GLES20.glBufferData(GLES20.GL_ELEMENT_ARRAY_BUFFER,part.indices.capacity()*2,part.indices,GLES20.GL_STATIC_DRAW);
   Integer texture=part.texture.isEmpty()?Integer.valueOf(0):textures.get(part.texture);if(texture==null){Bitmap image=loader.load(part.texture);if(image==null)throw new IOException("Native character texture missing");int[] names=new int[1];GLES20.glGenTextures(1,names,0);texture=names[0];textures.put(part.texture,texture);GLES20.glBindTexture(GLES20.GL_TEXTURE_2D,texture);GLES20.glTexParameteri(GLES20.GL_TEXTURE_2D,GLES20.GL_TEXTURE_MIN_FILTER,GLES20.GL_LINEAR);GLES20.glTexParameteri(GLES20.GL_TEXTURE_2D,GLES20.GL_TEXTURE_MAG_FILTER,GLES20.GL_LINEAR);GLES20.glTexParameteri(GLES20.GL_TEXTURE_2D,GLES20.GL_TEXTURE_WRAP_S,GLES20.GL_REPEAT);GLES20.glTexParameteri(GLES20.GL_TEXTURE_2D,GLES20.GL_TEXTURE_WRAP_T,GLES20.GL_REPEAT);try{GLUtils.texImage2D(GLES20.GL_TEXTURE_2D,0,image,0);}finally{image.recycle();}}
   draw.texture=texture;
  }if(GLES20.glGetError()!=GLES20.GL_NO_ERROR)throw new IOException("Native character GPU upload");models.put(model,created);return created;}
  catch(IOException|RuntimeException failure){for(Draw draw:created)GLES20.glDeleteBuffers(2,new int[]{draw.vertexBuffer,draw.indexBuffer},0);throw failure;}
 }
 public void draw(List<DragonQuestVActors.Actor> actors,float[] projection,DragonQuestVScenePainter.Textures loader)throws IOException{
  if(actors.isEmpty())return;
  GLES20.glUseProgram(program);GLES20.glUniformMatrix4fv(matrix,1,false,projection,0);GLES20.glEnable(GLES20.GL_DEPTH_TEST);GLES20.glDepthMask(true);GLES20.glDepthFunc(GLES20.GL_LEQUAL);GLES20.glEnable(GLES20.GL_CULL_FACE);GLES20.glCullFace(GLES20.GL_BACK);GLES20.glFrontFace(GLES20.GL_CW);GLES20.glEnable(GLES20.GL_BLEND);GLES20.glBlendFunc(GLES20.GL_SRC_ALPHA,GLES20.GL_ONE_MINUS_SRC_ALPHA);GLES20.glActiveTexture(GLES20.GL_TEXTURE0);GLES20.glUniform1i(GLES20.glGetUniformLocation(program,"uTexture"),0);for(int i=0;i<3;i++)GLES20.glEnableVertexAttribArray(i);
  for(DragonQuestVActors.Actor actor:actors)for(Draw draw:upload(actor.model,loader)){
   draw.part.skin(actor.matrices,draw.vertices);GLES20.glBindBuffer(GLES20.GL_ARRAY_BUFFER,draw.vertexBuffer);GLES20.glBufferData(GLES20.GL_ARRAY_BUFFER,draw.part.count*36,draw.vertices,GLES20.GL_STREAM_DRAW);GLES20.glBindBuffer(GLES20.GL_ELEMENT_ARRAY_BUFFER,draw.indexBuffer);GLES20.glBindTexture(GLES20.GL_TEXTURE_2D,draw.texture);GLES20.glUniform1i(GLES20.glGetUniformLocation(program,"uTextured"),draw.texture==0?0:1);GLES20.glVertexAttribPointer(0,3,GLES20.GL_FLOAT,false,36,0);GLES20.glVertexAttribPointer(1,2,GLES20.GL_FLOAT,false,36,12);GLES20.glVertexAttribPointer(2,4,GLES20.GL_FLOAT,false,36,20);GLES20.glDrawElements(GLES20.GL_TRIANGLES,draw.part.indices.capacity(),GLES20.GL_UNSIGNED_SHORT,0);
  }
  for(int i=0;i<3;i++)GLES20.glDisableVertexAttribArray(i);GLES20.glBindBuffer(GLES20.GL_ARRAY_BUFFER,0);GLES20.glBindBuffer(GLES20.GL_ELEMENT_ARRAY_BUFFER,0);GLES20.glDisable(GLES20.GL_BLEND);
 }
 @Override public void close(){for(List<Draw> draws:models.values())for(Draw draw:draws)GLES20.glDeleteBuffers(2,new int[]{draw.vertexBuffer,draw.indexBuffer},0);for(int texture:textures.values())GLES20.glDeleteTextures(1,new int[]{texture},0);models.clear();textures.clear();if(program!=0)GLES20.glDeleteProgram(program);program=0;}
}
