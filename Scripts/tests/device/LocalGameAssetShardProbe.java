import android.content.Context;
import android.content.ContextWrapper;
import com.chimeragaming.pixelnavigator.ui.LocalGameAssetShard;
import java.io.*;
import java.security.MessageDigest;
import java.util.Arrays;

public final class LocalGameAssetShardProbe {
    public static final class Pack {
        public String game="pokemon_odyssey",version="4.1";
        public String getGameId(){return game;}
        public String getInstallVersion(){return version;}
    }
    public static final class Shard {
        public String name="fixture.zip",hash;public long bytes;
        public String getName(){return name;}public String getSha256(){return hash;}public long getBytes(){return bytes;}
    }
    private static final class FixtureContext extends ContextWrapper {
        private final File root;
        FixtureContext(File root){super(null);this.root=root;}
        public File getCacheDir(){return new File(root,"cache");}
        public File getExternalFilesDir(String type){return new File(root,"external");}
    }
    interface Action { void run() throws Exception; }
    static void expectFailure(Action action) throws Exception {
        try {action.run();throw new AssertionError("Expected IOException");}catch(IOException expected){}
    }
    static void require(boolean condition,String text){if(!condition)throw new AssertionError(text);}
    static void write(File path,byte[] bytes) throws Exception {
        path.getParentFile().mkdirs();try(FileOutputStream out=new FileOutputStream(path)){out.write(bytes);}
    }
    static byte[] read(File path) throws Exception {
        ByteArrayOutputStream out=new ByteArrayOutputStream();try(FileInputStream in=new FileInputStream(path)){byte[] block=new byte[8192];int n;while((n=in.read(block))!=-1)out.write(block,0,n);}return out.toByteArray();
    }
    static String hash(byte[] bytes) throws Exception {
        StringBuilder value=new StringBuilder();for(byte b:MessageDigest.getInstance("SHA-256").digest(bytes))value.append(String.format("%02x",b&255));return value.toString();
    }
    public static void main(String[] args)throws Exception {
        final File root=new File(args[0]).getCanonicalFile();require(root.getPath().startsWith("/data/local/tmp/pn-local-shard-probe/"),"Private fixture root only");
        final FixtureContext context=new FixtureContext(root);final Pack pack=new Pack();final Shard shard=new Shard();
        byte[] bytes="original map shard fixture".getBytes("UTF-8");shard.bytes=bytes.length;shard.hash=hash(bytes);
        final File target=new File(context.getCacheDir(),"game_asset_packs/pokemon_odyssey/4.1/fixture.zip");
        File source=new File(context.getExternalFilesDir(null),"game_asset_pack_import/pokemon_odyssey/4.1/fixture.zip");
        require(!LocalGameAssetShard.stage(context,pack,shard,target),"Absent stage preserves normal download path");
        require(!target.exists(),"Absent stage does not create shard");
        write(source,bytes);require(LocalGameAssetShard.stage(context,pack,shard,target),"Valid stage copied");
        require(Arrays.equals(bytes,read(target)),"Original bytes copied");require(source.isFile(),"Source preserved");
        require(!new File(target.getParentFile(),".complete").exists(),"No install marker forged");
        long modified=target.lastModified();require(!LocalGameAssetShard.stage(context,pack,shard,target),"Valid cache preserved");require(modified==target.lastModified(),"Valid cache unmodified");
        write(target,"bad".getBytes("UTF-8"));require(LocalGameAssetShard.stage(context,pack,shard,target),"Invalid cache replaced with verified bytes");
        require(Arrays.equals(bytes,read(target)),"Replacement verified");require(target.delete(),"Fixture cache delete");
        write(source,"wrong-size".getBytes("UTF-8"));expectFailure(()->LocalGameAssetShard.stage(context,pack,shard,target));require(!target.exists(),"Wrong size leaves cache absent");
        byte[] changed=bytes.clone();changed[0]^=1;write(source,changed);expectFailure(()->LocalGameAssetShard.stage(context,pack,shard,target));require(!target.exists(),"Wrong hash leaves cache absent");
        write(source,bytes);pack.game="../other";require(!LocalGameAssetShard.stage(context,pack,shard,target),"Unsafe game is inert");pack.game="pokemon_odyssey";
        pack.version="..";require(!LocalGameAssetShard.stage(context,pack,shard,target),"Unsafe version is inert");pack.version="USA Rev 0-r3";require(!LocalGameAssetShard.stage(context,pack,shard,target),"Unsupported legacy version preserves normal download");pack.version="4.1";
        shard.name="../../other.zip";require(!LocalGameAssetShard.stage(context,pack,shard,target),"Unsafe name is inert");shard.name="fixture.zip";
        expectFailure(()->LocalGameAssetShard.stage(context,pack,shard,new File(root,"outside.zip")));
        require(!LocalGameAssetShard.stage(null,pack,shard,target),"Null context is inert");
        String[] names=target.getParentFile().list();for(String name:names)require(!name.contains("local-import"),"No temporary leak");
        System.out.println("PASS valid local stage, exact size/SHA, valid cache preservation, invalid cache replacement, source preservation, missing stage normal path, path/metadata guards, no install markers, no temporary leak");
    }
}
