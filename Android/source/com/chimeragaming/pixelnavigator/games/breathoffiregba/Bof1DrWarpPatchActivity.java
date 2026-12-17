package com.chimeragaming.pixelnavigator.games.breathoffiregba;

import android.app.Activity;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.widget.TextView;
import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.security.MessageDigest;
import java.util.concurrent.Executors;

/** Creates a separate cartridge copy from a SHA256-checked user document. */
public final class Bof1DrWarpPatchActivity extends Activity {
    private static final String SOURCE="3289aec193497c86c3c769b42c1024a1d491d48f15b90fcb58910dca0a79647a";
    private static final String TARGET="498bbd8612630e1cdad3b6ede2ad776f95dfabdc229bddcf08448bab06696287";
    private byte[] cartridge;private Uri original;private TextView text;
    @Override public void onCreate(Bundle state){
        super.onCreate(state);text=new TextView(this);text.setTextColor(0xffeeeeee);text.setBackgroundColor(0xff020711);text.setPadding(32,32,32,32);text.setTextSize(20);setContentView(text);
        text.setText("Select your unmodified Breath of Fire USA GBA ROM.");
        Intent pick=new Intent(Intent.ACTION_OPEN_DOCUMENT).setType("*/*").addCategory(Intent.CATEGORY_OPENABLE);startActivityForResult(pick,1);
    }
    private static byte[] bytes(InputStream input,int limit)throws Exception {
        try(InputStream stream=input;ByteArrayOutputStream out=new ByteArrayOutputStream()){
            byte[] buffer=new byte[8192];for(int n;(n=stream.read(buffer))!=-1;){if(out.size()+n>limit)throw new IllegalArgumentException("Unsupported ROM size");out.write(buffer,0,n);}return out.toByteArray();
        }
    }
    private static String hash(byte[] data)throws Exception {StringBuilder out=new StringBuilder();for(byte b:MessageDigest.getInstance("SHA-256").digest(data))out.append(String.format(java.util.Locale.ROOT,"%02x",b&255));return out.toString();}
    static byte[] apply(byte[] source,byte[] patch)throws Exception {
        if(!SOURCE.equals(hash(source)))throw new IllegalArgumentException("Requires the unmodified USA revision 0 ROM. Your original has not been changed.");
        byte[] target=source.clone();int at=5;
        if(patch.length<8||patch[0]!='P'||patch[1]!='A'||patch[2]!='T'||patch[3]!='C'||patch[4]!='H')throw new IllegalArgumentException("Invalid patch");
        while(at+3<=patch.length){
            if(patch[at]=='E'&&patch[at+1]=='O'&&patch[at+2]=='F'){if(!TARGET.equals(hash(target)))throw new IllegalArgumentException("Patch verification failed");return target;}
            if(at+5>patch.length)throw new IllegalArgumentException("Truncated patch");
            int offset=(patch[at]&255)<<16|(patch[at+1]&255)<<8|patch[at+2]&255;int size=(patch[at+3]&255)<<8|patch[at+4]&255;at+=5;
            if(size==0||at+size>patch.length||offset+size>target.length)throw new IllegalArgumentException("Invalid patch range");
            System.arraycopy(patch,at,target,offset,size);at+=size;
        }throw new IllegalArgumentException("Missing patch end");
    }
    @Override protected void onActivityResult(int request,int result,Intent data){
        super.onActivityResult(request,result,data);if(result!=RESULT_OK||data==null||data.getData()==null){finish();return;}
        final Uri uri=data.getData();
        if(request==1){
            original=uri;text.setText("Checking ROM and preparing the DrWarp copy...");
            Executors.newSingleThreadExecutor().execute(()->{
                try{cartridge=apply(bytes(getContentResolver().openInputStream(uri),4194304),bytes(getAssets().open("patches/bof1_drwarp_044.ips"),65536));
                    runOnUiThread(()->startActivityForResult(new Intent(Intent.ACTION_CREATE_DOCUMENT).setType("application/octet-stream").addCategory(Intent.CATEGORY_OPENABLE).putExtra(Intent.EXTRA_TITLE,"Breath of Fire (USA) DrWarp.gba"),2));
                }catch(Exception failure){show(failure.getMessage());}
            });
        }else if(request==2){
            if(uri.equals(original)||cartridge==null){show("Select a new file for the patched copy.");return;}
            Executors.newSingleThreadExecutor().execute(()->{
                try{
                    try(OutputStream output=getContentResolver().openOutputStream(uri,"w")){if(output==null)throw new IllegalStateException("Cannot save this document");output.write(cartridge);}
                    getContentResolver().takePersistableUriPermission(uri,Intent.FLAG_GRANT_READ_URI_PERMISSION|Intent.FLAG_GRANT_WRITE_URI_PERMISSION);
                    getSharedPreferences("pixelnavigator_roms",MODE_PRIVATE).edit().putString("breath_of_fire_gba",uri.toString()).putString("breath_of_fire_gba.sha256",TARGET).apply();
                    show("DrWarp copy created and selected for Breath of Fire. Launch the game, then enable DrWarp in Settings.");
                }
                catch(Exception failure){show(failure.getMessage());}
            });
        }
    }
    private void show(String message){runOnUiThread(()->text.setText(message));}
}
