package com.chimeragaming.pixelnavigator.ui;

import android.app.Instrumentation;
import android.content.*;
import android.database.*;
import android.net.Uri;
import android.os.*;
import android.provider.DocumentsContract;
import android.provider.DocumentsContract.Document;
import android.provider.DocumentsContract.Root;
import android.provider.DocumentsProvider;
import java.io.*;
import java.util.*;

/** Android SAF checks in a separate test package. No main-app data, Activities or emulator commands. */
public final class Dq4RendererSetupAudit extends Instrumentation {
    static final String AUTHORITY="com.chimeragaming.pixelnavigator.dq4rendererfixture.documents";
    static final String ROOT="/data/user/0/com.retroarch";
    static String run;
    int checks;
    public static final class Game {final String id;Game(String id){this.id=id;}public String getId(){return id;}}
    void check(boolean condition,String text){checks++;if(!condition)throw new AssertionError(text);}
    static File root(Context context){File file=new File(context.getFilesDir(),"renderer-fixture/"+run);file.mkdirs();return file;}
    static void write(File file,byte[] bytes)throws Exception{try(FileOutputStream out=new FileOutputStream(file)){out.write(bytes);}}
    public static final class Provider extends DocumentsProvider {
        @Override public boolean onCreate(){return true;}
        File file(String id)throws FileNotFoundException{
            if(id.equals(ROOT))return root(getContext());
            if(!id.startsWith(ROOT+"/"))throw new FileNotFoundException("Fixture root required");String name=id.substring(ROOT.length()+1);
            if(!name.matches("[A-Za-z0-9_. -]+")||name.equals(".")||name.equals(".."))throw new FileNotFoundException("Fixture filename required");return new File(root(getContext()),name);
        }
        MatrixCursor documents(String[] projection){return new MatrixCursor(projection==null?new String[]{Document.COLUMN_DOCUMENT_ID,Document.COLUMN_DISPLAY_NAME,Document.COLUMN_MIME_TYPE}:projection);}
        void row(MatrixCursor cursor,File file){MatrixCursor.RowBuilder row=cursor.newRow();for(String column:cursor.getColumnNames()){
            Object value=null;if(column.equals(Document.COLUMN_DOCUMENT_ID))value=file.equals(root(getContext()))?ROOT:ROOT+"/"+file.getName();
            else if(column.equals(Document.COLUMN_DISPLAY_NAME))value=file.getName();else if(column.equals(Document.COLUMN_MIME_TYPE))value=file.isDirectory()?Document.MIME_TYPE_DIR:"application/octet-stream";
            else if(column.equals(Document.COLUMN_FLAGS))value=file.isDirectory()?Document.FLAG_DIR_SUPPORTS_CREATE:Document.FLAG_SUPPORTS_WRITE|Document.FLAG_SUPPORTS_DELETE;
            else if(column.equals(Document.COLUMN_SIZE))value=file.length();row.add(value);
        }}
        @Override public Cursor queryRoots(String[] projection){MatrixCursor cursor=new MatrixCursor(projection==null?new String[]{Root.COLUMN_ROOT_ID,Root.COLUMN_DOCUMENT_ID,Root.COLUMN_TITLE,Root.COLUMN_FLAGS}:projection);MatrixCursor.RowBuilder row=cursor.newRow();for(String column:cursor.getColumnNames())row.add(column.equals(Root.COLUMN_FLAGS)?Root.FLAG_SUPPORTS_CREATE:column.equals(Root.COLUMN_DOCUMENT_ID)?ROOT:"fixture");return cursor;}
        @Override public Cursor queryDocument(String id,String[] projection)throws FileNotFoundException{File file=file(id);if(!file.exists())throw new FileNotFoundException(id);MatrixCursor cursor=documents(projection);row(cursor,file);return cursor;}
        @Override public Cursor queryChildDocuments(String id,String[] projection,String sort)throws FileNotFoundException{if(!id.equals(ROOT))throw new FileNotFoundException("Fixture root required");MatrixCursor cursor=documents(projection);File[] files=root(getContext()).listFiles();if(files!=null)for(File file:files)row(cursor,file);return cursor;}
        @Override public ParcelFileDescriptor openDocument(String id,String mode,CancellationSignal signal)throws FileNotFoundException{return ParcelFileDescriptor.open(file(id),ParcelFileDescriptor.parseMode(mode));}
        @Override public String createDocument(String parent,String mime,String name)throws FileNotFoundException{if(!parent.equals(ROOT)||(!name.equals(Dq4RendererPolicy.PROFILE)&&!name.equals(Dq4RendererPolicy.OPTIONS)))throw new FileNotFoundException("Only DQ4 files may be created");File file=file(ROOT+"/"+name);try{if(!file.createNewFile())throw new IOException("Already exists");}catch(IOException error){throw new FileNotFoundException(error.toString());}return ROOT+"/"+name;}
        @Override public void deleteDocument(String id)throws FileNotFoundException{File file=file(id);if(!file.getName().equals(Dq4RendererPolicy.PROFILE)&&!file.getName().equals(Dq4RendererPolicy.OPTIONS))throw new FileNotFoundException("Shared fixture files protected");if(!file.delete())throw new FileNotFoundException("Delete failed");}
        @Override public boolean isChildDocument(String parent,String child){return parent.equals(ROOT)&&child.startsWith(ROOT+"/")&&!child.substring(ROOT.length()+1).contains("/");}
    }
    @Override public void onCreate(Bundle args){super.onCreate(args);start();}
    @Override public void onStart(){Bundle result=new Bundle();int status=0;
        try{
            Context context=getTargetContext();run="run-"+System.currentTimeMillis();File folder=root(context);
            byte[] main="video_driver = \"gl\"\nsavefile_directory = \"/storage/emulated/0/Keep My Saves\"\nglobal_core_options = \"false\"\n".getBytes("UTF-8");write(new File(folder,"pixelnavigator.cfg"),main);
            byte[] options="swanstation_GPU_Renderer = \"Auto\"\nswanstation_CPU_Overclock = \"100\"\n".getBytes("UTF-8");write(new File(folder,"retroarch-core-options.cfg"),options);
            Uri tree=DocumentsContract.buildTreeDocumentUri(AUTHORITY,ROOT);Dq4RendererSetup.Documents store=new Dq4RendererSetup.Documents(context.getContentResolver(),tree,ROOT);
            check(Arrays.equals(main,store.read("pixelnavigator.cfg")),"SAF reads existing config");
            String path=Dq4RendererPolicy.prepare(store,ROOT+"/pixelnavigator.cfg");check(path.equals(ROOT+"/"+Dq4RendererPolicy.PROFILE),"Separate launch path");
            check(Arrays.equals(main,store.read("pixelnavigator.cfg")),"Shared launch profile unchanged");check(Arrays.equals(options,store.read("retroarch-core-options.cfg")),"Global core options unchanged");
            String created=Dq4RendererPolicy.text(store.read(Dq4RendererPolicy.PROFILE)),settings=Dq4RendererPolicy.text(store.read(Dq4RendererPolicy.OPTIONS));
            check(Dq4RendererPolicy.value(created,"core_options_path").equals(ROOT+"/"+Dq4RendererPolicy.OPTIONS),"DQ4 options path");
            check(Dq4RendererPolicy.value(created,"game_specific_options").equals("false"),"Per-content options do not override fix");check(Dq4RendererPolicy.value(created,"global_core_options").equals("true"),"Owned options file used");
            check(Dq4RendererPolicy.value(created,"savefile_directory").equals("/storage/emulated/0/Keep My Saves"),"Save location retained");check(Dq4RendererPolicy.value(settings,"swanstation_GPU_Renderer").equals("Software"),"Verified renderer");
            check(Dq4RendererPolicy.value(settings,"swanstation_CPU_Overclock").equals("100"),"Other available options retained");
            byte[] before=store.read(Dq4RendererPolicy.PROFILE);Dq4RendererPolicy.prepare(store,ROOT+"/pixelnavigator.cfg");check(Arrays.equals(before,store.read(Dq4RendererPolicy.PROFILE)),"Repeated launch stable");
            for(String other:new String[]{"breath_of_fire_iii","breath_of_fire_iv","pokemon_monomyth","dragon_warrior_iii"})check("unchanged".equals(Dq4RendererSetup.prepare(null,new Game(other),"com.retroarch","unchanged")),"Other game has no setup side effects");
            check(Dq4RendererSetup.prepare(context,new Game("dragon_quest_iv"),"invalid.package",ROOT+"/pixelnavigator.cfg")==null,"Unsupported package blocked");
            context.getSharedPreferences("pixelnavigator_settings",0).edit().putString("retroarch_managed_config_uri.v2.com.retroarch",DocumentsContract.buildDocumentUriUsingTree(tree,ROOT+"/pixelnavigator.cfg").toString()).commit();
            check(Dq4RendererSetup.prepare(context,new Game("dragon_quest_iv"),"com.retroarch",ROOT+"/pixelnavigator.cfg")==null,"Missing actual RetroArch grant blocked");
            check(Arrays.equals(before,store.read(Dq4RendererPolicy.PROFILE)),"Permission failure preserves existing owned files");
            boolean blocked=false;try{store.write("pixelnavigator.cfg",new byte[]{0});}catch(IOException expected){blocked=true;}check(blocked&&Arrays.equals(main,store.read("pixelnavigator.cfg")),"Shared file writes forbidden");
            blocked=false;try{store.read("../other.cfg");}catch(IOException expected){blocked=true;}check(blocked,"Traversal blocked");
            store.remove(Dq4RendererPolicy.PROFILE);store.remove(Dq4RendererPolicy.OPTIONS);check(store.read(Dq4RendererPolicy.PROFILE)==null&&store.read(Dq4RendererPolicy.OPTIONS)==null,"Only test-owned files removed");
            result.putString("stream","PASS "+checks+" Android SAF renderer setup checks; private fixture package only, no main-app or emulator changes\n");status=-1;
        }catch(Throwable error){result.putString("stream","FAIL after "+checks+" checks: "+android.util.Log.getStackTraceString(error));}finish(status,result);
    }
}
