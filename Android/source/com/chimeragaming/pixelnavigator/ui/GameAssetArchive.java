package com.chimeragaming.pixelnavigator.ui;

import android.content.Context;
import com.chimeragaming.pixelnavigator.assets.GameAssetPack;
import com.chimeragaming.pixelnavigator.assets.GameAssetPackRegistry;
import com.chimeragaming.pixelnavigator.assets.GameAssetPackStore;
import java.io.*;
import java.util.*;
import java.util.zip.*;

/** Read an original embedded archive or its installed, verified extracted files. */
public final class GameAssetArchive extends InputStream {
    private ZipInputStream bundled;
    private File root;
    private final ArrayDeque<File> pending = new ArrayDeque<>();
    private InputStream current;
    private boolean closed;

    public GameAssetArchive(Context context, String path) throws IOException {
        try {
            bundled = new ZipInputStream(context.getAssets().open(path));
            return;
        } catch (IOException missing) {
            if (!path.startsWith("games/") || !path.endsWith(".zip")) throw missing;
            int split = path.indexOf('/', 6);
            if (split < 0) throw missing;
            String game = path.substring(6, split);
            GameAssetPack pack = GameAssetPackRegistry.INSTANCE.find(context, game);
            if (pack == null || !GameAssetPackStore.INSTANCE.isInstalled(context, pack)) throw missing;
            root = GameAssetPackStore.INSTANCE.installDirectory(context, pack).getCanonicalFile();
            if (!root.isDirectory()) throw missing;
            pending.add(root);
        }
    }

    public ZipEntry getNextEntry() throws IOException {
        if (closed) throw new IOException("Game archive is closed");
        if (bundled != null) return bundled.getNextEntry();
        if (current != null) { current.close(); current = null; }
        while (!pending.isEmpty()) {
            File file = pending.removeFirst();
            if (!file.equals(root) && !file.getCanonicalPath().startsWith(root.getPath() + File.separator))
                throw new IOException("Unsafe installed game asset");
            if (file.getName().startsWith(".")) continue;
            if (file.isDirectory()) {
                File[] children = file.listFiles();
                if (children == null) throw new IOException("Cannot read installed game assets");
                Arrays.sort(children, Comparator.comparing(File::getName));
                for (int i = children.length - 1; i >= 0; i--) pending.addFirst(children[i]);
                continue;
            }
            String name = root.toPath().relativize(file.toPath()).toString().replace(File.separatorChar, '/');
            current = new FileInputStream(file);
            ZipEntry entry = new ZipEntry(name);entry.setSize(file.length());return entry;
        }
        return null;
    }

    @Override public int read() throws IOException {
        if (closed) throw new IOException("Game archive is closed");
        return bundled != null ? bundled.read() : current == null ? -1 : current.read();
    }
    @Override public int read(byte[] bytes, int offset, int length) throws IOException {
        if (closed) throw new IOException("Game archive is closed");
        return bundled != null ? bundled.read(bytes, offset, length) : current == null ? -1 : current.read(bytes, offset, length);
    }
    @Override public void close() throws IOException {
        closed = true;pending.clear();
        try { if (current != null) current.close(); }
        finally { if (bundled != null) bundled.close(); }
    }
}
