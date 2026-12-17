package com.chimeragaming.pixelnavigator.ui;

import android.content.*;
import android.database.Cursor;
import android.net.Uri;
import android.provider.DocumentsContract;
import android.provider.DocumentsContract.Document;
import java.io.*;
import java.util.*;

/** Uses the existing RetroArch folder permission; never edits its shared launch profile. */
public final class WizardryDisplaySetup {
    private static volatile String error;
    private WizardryDisplaySetup(){}
    public static String getLastError(){return error;}
    public static String prepare(Context context,Object game,String targetPackage,String mainPath,int displayId){
        try{
            if(game==null||!((String)game.getClass().getMethod("getId").invoke(game)).startsWith("wizardry_"))return mainPath;
            error=null;
            if(!Arrays.asList("com.retroarch","com.retroarch.aarch64","com.retroarch.ra32").contains(targetPackage))throw new IOException("Unsupported RetroArch package");
            String selected=context.getSharedPreferences("pixelnavigator_settings",0).getString("retroarch_managed_config_uri.v2."+targetPackage,"");
            if(selected.isEmpty()||mainPath==null)throw new IOException("RetroArch folder access is missing");
            Uri main=Uri.parse(selected);String id=DocumentsContract.getDocumentId(main);int slash=id.lastIndexOf('/');
            if(slash<0)throw new IOException("RetroArch profile folder is unavailable");String parent=id.substring(0,slash);
            String filename=id.substring(slash+1);Dq4RendererPolicy.safeName(filename);
            if(!mainPath.endsWith("/"+filename))throw new IOException("RetroArch profile path does not match its permission");
            String expected=id.startsWith("primary:")?"/storage/emulated/0/"+id.substring(8):id;
            if(!mainPath.equals(expected))throw new IOException("RetroArch profile path does not match its document");
            Uri tree=null;
            for(UriPermission permission:context.getContentResolver().getPersistedUriPermissions()){
                Uri candidate=permission.getUri();if(!permission.isReadPermission()||!permission.isWritePermission()||!DocumentsContract.isTreeUri(candidate))continue;
                try{RetroArchConfigAccess.validateFolder(candidate,targetPackage);String root=DocumentsContract.getTreeDocumentId(candidate);
                    if(candidate.getAuthority().equals(main.getAuthority())&&(parent.equals(root)||parent.startsWith(root+"/"))){tree=candidate;break;}
                }catch(Exception unrelated){}
            }
            if(tree==null)throw new IOException("Choose RetroArch's folder again to allow the Wizardry display fix");
            android.hardware.display.DisplayManager displays=(android.hardware.display.DisplayManager)context.getSystemService(Context.DISPLAY_SERVICE);android.view.Display display=displays==null?null:displays.getDisplay(displayId);if(display==null)throw new IOException("Selected game screen unavailable");android.graphics.Point size=new android.graphics.Point();display.getRealSize(size);return WizardryDisplayPolicy.prepare(new Documents(context.getContentResolver(),tree,parent),mainPath,size.x,size.y);
        }catch(Exception failed){error="Could not save Wizardry's display setting. Check RetroArch folder access and free space, then retry.\n\n"+failed.getMessage();return null;}
    }
    static final class Documents implements Dq4RendererPolicy.Store {
        final ContentResolver resolver;final Uri tree;final String parent;
        Documents(ContentResolver resolver,Uri tree,String parent){this.resolver=resolver;this.tree=tree;this.parent=parent;}
        Uri find(String name,boolean create)throws IOException{
            Dq4RendererPolicy.safeName(name);
            Uri children=DocumentsContract.buildChildDocumentsUriUsingTree(tree,parent);
            try(Cursor cursor=resolver.query(children,new String[]{Document.COLUMN_DOCUMENT_ID,Document.COLUMN_DISPLAY_NAME,Document.COLUMN_MIME_TYPE},null,null,null)){
                if(cursor==null)throw new IOException("RetroArch folder cannot be read");
                Uri result=null;while(cursor.moveToNext())if(name.equals(cursor.getString(1))){
                    if(result!=null||Document.MIME_TYPE_DIR.equals(cursor.getString(2))||!(parent+"/"+name).equals(cursor.getString(0)))throw new IOException("Unexpected RetroArch profile document");
                    result=DocumentsContract.buildDocumentUriUsingTree(tree,cursor.getString(0));
                }if(result!=null||!create)return result;
            }
            if(!name.equals(WizardryDisplayPolicy.PROFILE))throw new IOException("Only the Wizardry launch files can be created");
            try{Uri result=DocumentsContract.createDocument(resolver,DocumentsContract.buildDocumentUriUsingTree(tree,parent),"application/octet-stream",name);
                if(result==null||!(parent+"/"+name).equals(DocumentsContract.getDocumentId(result)))throw new IOException("RetroArch could not create the Wizardry launch file");return result;
            }catch(SecurityException failed){throw new IOException("RetroArch folder permission was denied",failed);}
        }
        public byte[] read(String name)throws IOException{
            Uri file=find(name,false);if(file==null)return null;
            try(InputStream input=resolver.openInputStream(file);ByteArrayOutputStream output=new ByteArrayOutputStream()){
                if(input==null)throw new IOException("RetroArch profile cannot be opened");byte[] buffer=new byte[8192];int n;
                while((n=input.read(buffer))!=-1){if(output.size()+n>2*1024*1024)throw new IOException("RetroArch profile is too large");output.write(buffer,0,n);}return output.toByteArray();
            }
        }
        public void write(String name,byte[] bytes)throws IOException{
            if(!name.equals(WizardryDisplayPolicy.PROFILE))throw new IOException("Shared RetroArch files cannot be written");
            Uri file=find(name,true);try(OutputStream out=resolver.openOutputStream(file,"wt")){if(out==null)throw new IOException("RetroArch profile cannot be written");out.write(bytes);}
        }
        public void remove(String name)throws IOException{
            if(!name.equals(WizardryDisplayPolicy.PROFILE))throw new IOException("Shared RetroArch files cannot be removed");
            Uri file=find(name,false);if(file!=null&&!DocumentsContract.deleteDocument(resolver,file))throw new IOException("Could not remove incomplete Wizardry profile");
        }
    }
}
