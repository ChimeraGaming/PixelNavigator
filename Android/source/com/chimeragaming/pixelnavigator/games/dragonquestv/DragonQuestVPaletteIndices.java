package com.chimeragaming.pixelnavigator.games.dragonquestv;
import java.io.*;import java.nio.*;

/** Exact original texture indices addressed into the current native RGBA palette. */
public final class DragonQuestVPaletteIndices {
 public final int width,height,colors;private final byte[] indices;
 private DragonQuestVPaletteIndices(int width,int height,int colors,byte[] indices){this.width=width;this.height=height;this.colors=colors;this.indices=indices;}
 static int integer(DataInputStream in)throws IOException{return Integer.reverseBytes(in.readInt());}
 public static DragonQuestVPaletteIndices read(InputStream stream)throws IOException{
  DataInputStream in=new DataInputStream(new BufferedInputStream(stream));if(integer(in)!=0x50355144||integer(in)!=1)throw new IOException("Native indexed texture format");int width=integer(in),height=integer(in),colors=integer(in);
  if(width<1||height<1||width>4096||height>4096||(colors!=16&&colors!=256))throw new IOException("Native indexed texture bounds");byte[] pixels=new byte[width*height];in.readFully(pixels);for(byte index:pixels)if((index&255)>=colors)throw new IOException("Native palette index");if(in.read()!=-1)throw new IOException("Native indexed texture tail");return new DragonQuestVPaletteIndices(width,height,colors,pixels);
 }
 public void rgba(DragonQuestVTextureFrames.Frame palette,ByteBuffer output){
  if(palette.pixels<colors||output.capacity()!=indices.length*4)throw new IllegalArgumentException("Native palette frame dimensions");output.position(0);for(byte index:indices){int at=(index&255)*4;output.put(palette.rgba[at]).put(palette.rgba[at+1]).put(palette.rgba[at+2]).put((byte)Math.min(255,(palette.rgba[at+3]&255)*2));}output.position(0);
 }
}
