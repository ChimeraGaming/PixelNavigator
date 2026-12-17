package com.chimeragaming.pixelnavigator.livetest;

import android.app.Activity;
import android.app.Instrumentation;
import android.content.*;
import android.database.Cursor;
import android.net.Uri;
import android.os.Bundle;
import android.os.Process;
import android.provider.DocumentsContract;
import android.provider.DocumentsContract.Document;
import java.io.*;
import java.lang.reflect.Method;
import java.security.MessageDigest;
import java.util.*;

/** Verify the existing private profile with ordinary app access, then restore it. */
public final class RetroArchExistingConfigLiveTest extends Instrumentation {
    private static final String PACKAGE="com.retroarch",ROOT="/data/user/0/"+PACKAGE;
    private static final String KEY="retroarch_managed_config_uri.v2."+PACKAGE;
    private ContentResolver resolver;
    private boolean seedMissing;
    private byte[] read(Uri uri)throws IOException {
        try(InputStream in=resolver.openInputStream(uri);ByteArrayOutputStream out=new ByteArrayOutputStream()) {
            if(in==null)throw new IOException("Provider returned no input stream");
            byte[] buffer=new byte[4096];int n;while((n=in.read(buffer))>=0)out.write(buffer,0,n);return out.toByteArray();
        }
    }
    private void write(Uri uri,byte[] data)throws IOException {
        try(OutputStream out=resolver.openOutputStream(uri,"wt")){if(out==null)throw new IOException("Provider returned no output stream");out.write(data);}
    }
    private static void check(boolean value,String message){if(!value)throw new AssertionError(message);}
    private static String hash(byte[] data)throws Exception {
        StringBuilder value=new StringBuilder();for(byte b:MessageDigest.getInstance("SHA-256").digest(data))value.append(String.format(Locale.US,"%02x",b&255));return value.toString();
    }
    private static List<String> unrelated(byte[] data)throws Exception {
        List<String> lines=new ArrayList<>();
        for(String line:new String(data,"UTF-8").split("\\r?\\n")) {
            String key=line.split("=",2)[0].trim();
            if(!key.equals("network_cmd_enable")&&!key.equals("network_cmd_port")&&!key.equals("config_save_on_exit"))lines.add(line);
        }
        return lines;
    }
    public void onCreate(Bundle arguments){seedMissing=arguments!=null&&"true".equals(arguments.getString("seed_missing"));super.onCreate(arguments);start();}
    public void onStart() {
        Bundle result=new Bundle();Uri config=null;byte[] original=null;boolean touched=false,temporary=false;Uri active=null;byte[] activeBytes=null;
        SharedPreferences preferences=null;String selected=null;boolean hadSelection=false;
        Set<String> originalGrants=new HashSet<>();boolean savedGrants=false;
        try {
            Context context=getTargetContext();resolver=context.getContentResolver();int uid=Process.myUid();
            check(uid==context.getApplicationInfo().uid&&uid>=10000,"Test must run as the normal app UID");
            result.putInt("uid",uid);
            try(FileInputStream status=new FileInputStream("/proc/self/attr/current")) {
                byte[] bytes=new byte[512];int n=status.read(bytes);String label=new String(bytes,0,n,"UTF-8").trim();
                check(label.contains("untrusted_app"),"Test is not in the normal app SELinux domain: "+label);result.putString("selinux",label);
            }
            boolean denied=false;try(FileInputStream raw=new FileInputStream(ROOT+"/retroarch.cfg")){raw.read();}catch(IOException|SecurityException expected){denied=true;}
            check(denied,"Private path was directly accessible; cannot establish a non-root result");result.putString("direct_path","DENIED");
            Uri tree=null;
            for(UriPermission grant:resolver.getPersistedUriPermissions()) {
                originalGrants.add(grant.getUri().toString());
                if(grant.isReadPermission()&&grant.isWritePermission()&&(PACKAGE+".documents").equals(grant.getUri().getAuthority())
                        &&DocumentsContract.isTreeUri(grant.getUri())&&grant.getUri().getPathSegments().size()==2
                        &&ROOT.equals(DocumentsContract.getTreeDocumentId(grant.getUri())))tree=grant.getUri();
            }
            savedGrants=true;check(tree!=null,"No saved RetroArch folder permission; initial picker authorization is required");
            Uri children=DocumentsContract.buildChildDocumentsUriUsingTree(tree,ROOT);int matching=0;StringBuilder names=new StringBuilder();
            try(Cursor cursor=resolver.query(children,new String[]{Document.COLUMN_DOCUMENT_ID,Document.COLUMN_DISPLAY_NAME},null,null,null)) {
                check(cursor!=null,"Provider folder query failed");
                while(cursor.moveToNext()) {
                    if(names.length()>0)names.append(", ");names.append(cursor.getString(1));
                    if("retroarch.cfg".equals(cursor.getString(1))) {config=DocumentsContract.buildDocumentUriUsingTree(tree,cursor.getString(0));matching++;}
                }
            }
            result.putString("folder_entries",names.toString());
            if(matching==0) {
                Uri files=DocumentsContract.buildChildDocumentsUriUsingTree(tree,ROOT+"/files");
                try(Cursor cursor=resolver.query(files,new String[]{Document.COLUMN_DOCUMENT_ID,Document.COLUMN_DISPLAY_NAME},null,null,null)) {
                    check(cursor!=null,"Provider files query failed");StringBuilder childrenNames=new StringBuilder();
                    while(cursor.moveToNext()) {
                        if(childrenNames.length()>0)childrenNames.append(", ");childrenNames.append(cursor.getString(1));
                        if("retroarch.cfg".equals(cursor.getString(1))) {config=DocumentsContract.buildDocumentUriUsingTree(tree,cursor.getString(0));matching++;}
                    }
                    result.putString("files_entries",childrenNames.toString());
                }
            }
            if(matching==0&&seedMissing) {
                preferences=context.getSharedPreferences("pixelnavigator_settings",0);
                String current=preferences.getString(KEY,"");check(!current.isEmpty(),"No active config to copy");active=Uri.parse(current);activeBytes=read(active);
                Uri parent=DocumentsContract.buildDocumentUriUsingTree(tree,ROOT);
                config=DocumentsContract.createDocument(resolver,parent,"application/octet-stream","retroarch.cfg");
                check(config!=null,"Temporary private profile creation failed");temporary=true;
                check((ROOT+"/retroarch.cfg").equals(DocumentsContract.getDocumentId(config)),"Temporary config filename changed");
                String text=new String(activeBytes,"UTF-8");
                for(String key:new String[]{"network_cmd_enable","network_cmd_port","config_save_on_exit"})
                    text=text.replaceAll("(?m)^"+key+"\\s*=.*$",key+" = \""+(key.equals("network_cmd_port")?"12345":"false")+"\"");
                write(config,(text+"\n# Existing private profile verification\n").getBytes("UTF-8"));matching=1;
                result.putString("profile_source","temporary retroarch.cfg copied from active profile; no default config was present");
            }else result.putString("profile_source","existing default profile");
            check(matching==1,"Expected exactly one default retroarch.cfg, found "+matching);
            String actualPath=DocumentsContract.getDocumentId(config);denied=false;
            try(FileInputStream raw=new FileInputStream(actualPath)){raw.read();}catch(IOException|SecurityException expected){denied=true;}
            check(denied,"Actual private config path was directly accessible");
            original=read(config);check(original.length>0,"Default profile is empty");result.putString("original_sha256",hash(original));
            File backup=new File(context.getCacheDir(),"retroarch-existing-live-backup.cfg");
            try(OutputStream out=new FileOutputStream(backup)){out.write(original);}
            check(Arrays.equals(original,readFile(backup)),"Private profile backup failed");
            preferences=context.getSharedPreferences("pixelnavigator_settings",0);hadSelection=preferences.contains(KEY);selected=preferences.getString(KEY,"");
            Class<?> helper=Class.forName("com.chimeragaming.pixelnavigator.ui.RetroArchConfigAccess");
            Method patch=helper.getMethod("writeSelection",Context.class,Uri.class,String.class);
            touched=true;Object path=patch.invoke(null,context,config,PACKAGE);
            check(actualPath.equals(path),"Production existing-profile update failed: "+path);
            byte[] modified=read(config);String text=new String(modified,"UTF-8");
            check(text.contains("network_cmd_enable = \"true\"")&&text.contains("network_cmd_port = \"55355\"")
                    &&text.contains("config_save_on_exit = \"true\""),"Required settings were not saved");
            check(unrelated(original).equals(unrelated(modified)),"Unrelated profile settings changed");
            check(DocumentsContract.getDocumentId(Uri.parse(preferences.getString(KEY,""))).equals(actualPath),"Existing profile selection not saved");
            Object again=patch.invoke(null,context,config,PACKAGE);byte[] repeated=read(config);
            check(path.equals(again)&&new String(modified,"UTF-8").replaceAll("[\\r\\n]+$","").equals(new String(repeated,"UTF-8").replaceAll("[\\r\\n]+$","")),"Repeated setup changed configuration content");
            result.putString("repeat_update",Arrays.equals(modified,repeated)?"identical bytes":"identical settings; existing writer adds a trailing blank line");
            result.putString("provider","com.retroarch.documents");result.putString("profile",actualPath);
            result.putString("result","PASS: normal app UID; direct private path denied; saved folder grant discovered default profile; production merge/readback and repeat update passed; unrelated settings preserved");
        }catch(Throwable error){result.putString("result","FAIL: "+error);error.printStackTrace();}
        finally {
            try {
                if(touched&&original!=null){write(config,original);check(Arrays.equals(original,read(config)),"Original config bytes were not restored");result.putString("restore_sha256",hash(read(config)));}
                if(selected!=null){SharedPreferences.Editor editor=preferences.edit();if(hadSelection)editor.putString(KEY,selected);else editor.remove(KEY);check(editor.commit(),"Original profile selection restore failed");}
                if(temporary){check(DocumentsContract.deleteDocument(resolver,config),"Temporary default profile cleanup failed");result.putString("temporary_profile","REMOVED");}
                if(activeBytes!=null){check(Arrays.equals(activeBytes,read(active)),"Active profile was changed");result.putString("active_profile","UNCHANGED");}
                if(savedGrants)for(UriPermission grant:resolver.getPersistedUriPermissions())if(!originalGrants.contains(grant.getUri().toString()))
                    resolver.releasePersistableUriPermission(grant.getUri(),(grant.isReadPermission()?1:0)|(grant.isWritePermission()?2:0));
            }catch(Exception error){result.putString("restore_error",error.toString());result.putString("result","FAIL: cleanup "+error);}
            finish(result.getString("result","").startsWith("PASS:")?Activity.RESULT_OK:Activity.RESULT_CANCELED,result);
        }
    }
    private static byte[] readFile(File file)throws IOException {
        try(InputStream in=new FileInputStream(file);ByteArrayOutputStream out=new ByteArrayOutputStream()) {
            byte[] bytes=new byte[4096];int n;while((n=in.read(bytes))>=0)out.write(bytes,0,n);return out.toByteArray();
        }
    }
}
