package com.chimeragaming.pixelnavigator.games.jak;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.opengl.GLES30;
import android.opengl.GLSurfaceView;
import android.opengl.GLUtils;
import android.opengl.Matrix;
import android.view.MotionEvent;
import com.chimeragaming.pixelnavigator.ui.GameAssetOpener;
import java.io.BufferedInputStream;
import java.io.DataInputStream;
import java.io.FileNotFoundException;
import java.io.InputStream;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Comparator;
import java.util.IdentityHashMap;
import java.util.List;
import javax.microedition.khronos.egl.EGLConfig;
import javax.microedition.khronos.opengles.GL10;

final class PrecursorTerrainView extends GLSurfaceView {
    private static final String ROOT = "games/jak_precursor_legacy_ps2/maps/";
    private static final float OVERVIEW_YAW = 205;
    private static final float OVERVIEW_PITCH = 50;
    private static final float FIELD_OF_VIEW = 35;
    private static final double MAP_GAMMA = .82;
    private static final float OVERVIEW_CROP = 2.12f;
    static final float MIN_ZOOM = 1 / OVERVIEW_CROP;
    private final TerrainRenderer renderer;
    private final Runnable redraw, failed;
    private volatile String scene;
    private volatile int sceneOceanColor;
    private volatile PrecursorTransition[] transitions = PrecursorTransition.NONE;
    private volatile int transitionMask;
    private volatile Camera camera = new Camera(OVERVIEW_YAW, OVERVIEW_PITCH, 1, 0, 0);
    private volatile Projection visible;
    private volatile PlayerFocus playerFocus;
    private volatile DummyLayer practiceDummies;
    private volatile float gameYaw = Float.NaN;
    private float touchX, touchY, angle, span, midY;

    PrecursorTerrainView(Context context, Runnable redraw, Runnable failed) {
        super(context);
        this.redraw = redraw;
        this.failed = failed;
        setEGLContextClientVersion(3);
        setEGLConfigChooser(8, 8, 8, 8, 24, 0);
        renderer = new TerrainRenderer();
        setRenderer(renderer);
        setRenderMode(RENDERMODE_WHEN_DIRTY);
    }

    void showScene(String path, int oceanColor) {
        showScene(path, oceanColor, PrecursorTransition.NONE);
    }

    void showScene(String path, int oceanColor, PrecursorTransition[] routes) {
        if (path.equals(scene)) return;
        transitions = routes;
        transitionMask = 0;
        sceneOceanColor = oceanColor;
        scene = path;
        visible = null;
        Camera previous = camera;
        camera = new Camera(previous.yaw, previous.pitch, previous.zoom, 0, 0);
        requestRender();
    }

    void followPlayer(float x, float y, float z) {
        followPlayer(x, y, z, false);
    }

    void followPlayer(float x, float y, float z, boolean recenter) {
        Camera current = camera;
        boolean resetPan = recenter && current.zoom > 1 && (current.manualCenter || current.x != 0 || current.z != 0);
        if (resetPan) camera = new Camera(current.yaw, current.pitch, current.zoom, 0, 0);
        PlayerFocus previous = playerFocus;
        boolean moved = previous == null || previous.x != x || previous.y != y || previous.z != z;
        if (moved) playerFocus = new PlayerFocus(x, y, z);
        PrecursorTransition[] routes = transitions;
        int mask = 0;
        for (int i = 0; i < routes.length; i++)
            if (routes[i].near(x, y, z)) mask |= 1 << i;
        boolean changedRoutes = mask != transitionMask;
        transitionMask = mask;
        if (changedRoutes || resetPan || (moved && current.zoom > 1)) requestRender();
    }

    static final float MAX_ZOOM = 12;
    private volatile int light = 0xffffff;
    private volatile boolean clearForeground = true;

    void setClearForeground(boolean enabled) {
        if (clearForeground == enabled) return;
        clearForeground = enabled;
        requestRender();
    }
    private volatile float[] lamps;

    void setLamps(float[] positions) {
        if (lamps == positions) return;
        lamps = positions;
        requestRender();
    }

    void setLight(int rgb) {
        if (light == rgb) return;
        light = rgb;
        requestRender();
    }

    void setGameYaw(float yaw) {
        if (Float.compare(yaw, gameYaw) == 0) return;
        gameYaw = yaw;
        requestRender();
    }

    void setPracticeDummies(String path, List<Dummy> dummies) {
        DummyLayer previous = practiceDummies;
        if (dummies.isEmpty() && previous == null) return;
        practiceDummies = dummies.isEmpty() ? null : new DummyLayer(path, dummies);
        requestRender();
    }

    void resetCamera() {
        resetCamera(1);
    }

    void resetCamera(float zoom) {
        camera = new Camera(OVERVIEW_YAW, OVERVIEW_PITCH, zoom, 0, 0);
        requestRender();
    }

    Projection projection() { return visible; }
    float zoom() { return camera.zoom; }

    void gesture(MotionEvent event) {
        int action = event.getActionMasked();
        int count = event.getPointerCount();
        if (action == MotionEvent.ACTION_POINTER_UP && count == 2) {
            int index = 1 - event.getActionIndex();
            touchX = event.getX(index);
            touchY = event.getY(index);
            return;
        }
        if (count > 2 || action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL) return;
        Camera previous = camera;
        if (count == 2) {
            float dx = event.getX(1) - event.getX(0), dy = event.getY(1) - event.getY(0);
            float nextSpan = (float) Math.hypot(dx, dy);
            float nextAngle = (float) Math.toDegrees(Math.atan2(dy, dx));
            float nextMidY = (event.getY(0) + event.getY(1)) * .5f;
            if (action == MotionEvent.ACTION_MOVE && span > 0 && nextSpan > 0) {
                float twist = (nextAngle - angle + 540) % 360 - 180;
                float yaw = Float.isFinite(gameYaw) ? previous.yaw : (previous.yaw + twist + 360) % 360;
                float pitch = clamp(previous.pitch + (nextMidY - midY) * .18f, 22, 84);
                float zoom = clamp(previous.zoom * nextSpan / span, MIN_ZOOM, MAX_ZOOM);
                camera = new Camera(yaw, pitch, zoom, previous.x, previous.z,
                        previous.manualCenter || zoom != previous.zoom, previous.center(playerFocus));
                requestRender();
            }
            span = nextSpan;
            angle = nextAngle;
            midY = nextMidY;
        } else {
            float x = event.getX(), y = event.getY();
            if (action == MotionEvent.ACTION_MOVE && getHeight() > 0) {
                double yaw = Math.toRadians(activeYaw(previous));
                float unit = .9f / (getHeight() * previous.zoom * OVERVIEW_CROP);
                float dx = (x - touchX) * unit, dy = (y - touchY) * unit;
                float nextX = previous.x - dx * (float) Math.cos(yaw) - dy * (float) Math.sin(yaw);
                float nextZ = previous.z + dx * (float) Math.sin(yaw) - dy * (float) Math.cos(yaw);
                camera = new Camera(previous.yaw, previous.pitch, previous.zoom,
                        clamp(nextX, -.65f, .65f), clamp(nextZ, -.65f, .65f),
                        previous.manualCenter, previous.anchor);
                requestRender();
            }
            touchX = x;
            touchY = y;
        }
    }

    private float activeYaw(Camera current) {
        float heading = gameYaw;
        return Float.isFinite(heading) ? heading : current.yaw;
    }

    private static float clamp(float value, float min, float max) {
        return Math.max(min, Math.min(max, value));
    }

    private static final class Camera {
        final float yaw, pitch, zoom, x, z;
        final boolean manualCenter;
        final PlayerFocus anchor;

        Camera(float yaw, float pitch, float zoom, float x, float z) {
            this(yaw, pitch, zoom, x, z, false, null);
        }

        Camera(float yaw, float pitch, float zoom, float x, float z, boolean manualCenter, PlayerFocus anchor) {
            this.yaw = yaw; this.pitch = pitch; this.zoom = zoom; this.x = x; this.z = z;
            this.manualCenter = manualCenter;
            this.anchor = anchor;
        }

        PlayerFocus center(PlayerFocus player) {
            if (manualCenter) return anchor;
            return zoom > 1 ? player : null;
        }
    }

    private static final class PlayerFocus {
        final float x, y, z;
        PlayerFocus(float x, float y, float z) {
            this.x = x; this.y = y; this.z = z;
        }
    }

    static final class Dummy {
        final Bitmap image;
        final float x, y, z, height;

        Dummy(Bitmap image, float x, float y, float z, float height) {
            this.image = image;
            this.x = x;
            this.y = y;
            this.z = z;
            this.height = height;
        }
    }

    private static final class DummyLayer {
        final String path;
        final List<Dummy> dummies;

        DummyLayer(String path, List<Dummy> dummies) {
            this.path = path;
            this.dummies = dummies;
        }
    }

    static final class Projection {
        private final float[] m;
        private final int width, height;
        private final PlayerFocus followedPlayer;
        final float heading;
        Projection(float[] matrix, int width, int height, PlayerFocus followedPlayer, float heading) {
            this.heading = heading;
            m = matrix; this.width = width; this.height = height;
            this.followedPlayer = followedPlayer;
        }

        boolean player(float x, float y, float z, float[] result) {
            PlayerFocus focus = followedPlayer;
            return focus == null ? point(x, y, z, result) : point(focus.x, focus.y, focus.z, result);
        }

        boolean point(float x, float y, float z, float[] result) {
            float w = m[3]*x + m[7]*y + m[11]*z + m[15];
            if (w <= 0) return false;
            float sx = (m[0]*x + m[4]*y + m[8]*z + m[12])/w;
            float sy = (m[1]*x + m[5]*y + m[9]*z + m[13])/w;
            result[0] = (sx + 1)*width*.5f;
            result[1] = (1 - sy)*height*.5f;
            return true;
        }
    }

    private final class TerrainRenderer implements Renderer {
        private final ArrayList<Part> parts = new ArrayList<>();
        private final int[] handle = new int[1];
        private final IdentityHashMap<Bitmap, Integer> dummyTextures = new IdentityHashMap<>();
        private int dummyPosition, dummyRight;
        private float[] bounds;
        private Framing framing;
        private int[] textures = new int[0];
        private int width, height, program, mvp, clip, material, wrapping, alpha, ambient, cutaway, cutFloor, lampPositions, lampCount, lampStrength;
        private final float[] nearbyLamps = new float[12], lampDistances = new float[4];
        private String uploaded;
        private boolean stopped;

        @Override public void onSurfaceCreated(GL10 unused, EGLConfig config) {
            try {
                parts.clear();
                dummyTextures.clear();
                textures = new int[0];
                uploaded = null;
                stopped = false;
                program = program();
                mvp = GLES30.glGetUniformLocation(program, "mvp");
                dummyPosition = GLES30.glGetUniformLocation(program, "dummy_position");
                dummyRight = GLES30.glGetUniformLocation(program, "dummy_right");
                clip = GLES30.glGetUniformLocation(program, "bounds");
                material = GLES30.glGetUniformLocation(program, "factor");
                wrapping = GLES30.glGetUniformLocation(program, "wrap_mode");
                alpha = GLES30.glGetUniformLocation(program, "alpha_rule");
                ambient = GLES30.glGetUniformLocation(program, "ambient");
                cutaway = GLES30.glGetUniformLocation(program, "cutaway");
                cutFloor = GLES30.glGetUniformLocation(program, "cut_floor");
                lampPositions = GLES30.glGetUniformLocation(program, "lamps[0]");
                lampCount = GLES30.glGetUniformLocation(program, "lamp_count");
                lampStrength = GLES30.glGetUniformLocation(program, "lamp_strength");
                GLES30.glEnable(GLES30.GL_DEPTH_TEST);
                GLES30.glDepthFunc(GLES30.GL_LEQUAL);
                GLES30.glBlendFuncSeparate(GLES30.GL_SRC_ALPHA, GLES30.GL_ONE_MINUS_SRC_ALPHA,
                        GLES30.GL_ONE, GLES30.GL_ONE_MINUS_SRC_ALPHA);
            } catch (RuntimeException failure) {
                stop(failure);
            }
        }

        @Override public void onSurfaceChanged(GL10 unused, int width, int height) {
            this.width = width;
            this.height = height;
            framing = null;
        }

        @Override public void onDrawFrame(GL10 unused) {
            if (stopped || width <= 0 || height <= 0 || scene == null) return;
            try {
                String next = scene;
                if (!next.equals(uploaded)) {
                    load(next);
                    framing = null;
                }
                int visibleRoutes = transitionMask;
                loadVisibleTransitions(transitions, visibleRoutes);
                if (framing == null) framing = new Framing(bounds, width / (float) height);
                PlayerFocus focus = playerFocus;
                Camera current = camera;
                float heading = activeYaw(current);
                float[] matrix = cameraMatrix(current, focus, framing, heading);
                GLES30.glViewport(0, 0, width, height);
                GLES30.glDepthMask(true);
                int ocean = sceneOceanColor;
                int rgb = light;
                float red = (rgb >> 16 & 255) / 255f;
                float green = (rgb >> 8 & 255) / 255f;
                float blue = (rgb & 255) / 255f;
                if (ocean == 0) GLES30.glClearColor(2 / 255f, 7 / 255f, 17 / 255f, 1);
                else GLES30.glClearColor(oceanChannel(ocean >> 16) * red, oceanChannel(ocean >> 8) * green,
                        oceanChannel(ocean) * blue, 1);
                GLES30.glClear(GLES30.GL_COLOR_BUFFER_BIT | GLES30.GL_DEPTH_BUFFER_BIT);
                GLES30.glUseProgram(program);
                GLES30.glUniform3f(ambient, red, green, blue);
                setNearbyLamps(current, focus, red);
                GLES30.glUniformMatrix4fv(mvp, 1, false, matrix, 0);
                GLES30.glUniform4f(clip, bounds[0], bounds[2], bounds[3], bounds[5]);
                boolean blend = false;
                GLES30.glDisable(GLES30.GL_BLEND);
                drawPracticeDummies(next, heading);
                setCutaway(matrix, current, focus);
                float[] activeBounds = bounds;
                for (Part part : parts) {
                    if (part.routeMask != 0 && (part.routeMask & visibleRoutes) == 0) continue;
                    float[] partBounds = part.transitionBounds == null ? bounds : part.transitionBounds;
                    if (partBounds != activeBounds) {
                        activeBounds = partBounds;
                        GLES30.glUniform4f(clip, partBounds[0], partBounds[2], partBounds[3], partBounds[5]);
                    }
                    if (part.blend != blend) {
                        blend = part.blend;
                        if (blend) GLES30.glEnable(GLES30.GL_BLEND);
                        else GLES30.glDisable(GLES30.GL_BLEND);
                        GLES30.glDepthMask(!blend);
                    }
                    GLES30.glBindTexture(GLES30.GL_TEXTURE_2D, textures[part.texture]);
                    GLES30.glUniform4fv(material, 1, part.factor, 0);
                    GLES30.glUniform2i(wrapping, part.wrapU, part.wrapV);
                    GLES30.glUniform2f(alpha, part.cutoff, blend ? 1 : 0);
                    GLES30.glBindVertexArray(part.vao);
                    GLES30.glDrawElements(GLES30.GL_TRIANGLES, part.indices, GLES30.GL_UNSIGNED_INT, 0);
                }
                GLES30.glBindVertexArray(0);
                if (next.equals(scene)) {
                    visible = new Projection(matrix, width, height, current.zoom > 1 ? focus : null, heading);
                    post(redraw);
                }
            } catch (IOException | RuntimeException failure) {
                stop(failure);
            }
        }

        private void drawPracticeDummies(String path, float heading) {
            DummyLayer layer = practiceDummies;
            if (layer == null || !layer.path.equals(path)) return;
            float rightX = (float) Math.cos(Math.toRadians(heading));
            float rightZ = (float) -Math.sin(Math.toRadians(heading));
            GLES30.glBindVertexArray(0);
            GLES30.glUniform4f(cutaway, 0, 0, 0, 0);
            GLES30.glUniform4f(material, 1, 1, 1, 1);
            GLES30.glUniform2i(wrapping, GLES30.GL_CLAMP_TO_EDGE, GLES30.GL_CLAMP_TO_EDGE);
            GLES30.glUniform2f(alpha, .5f, 0);
            for (Dummy dummy : layer.dummies) {
                Integer texture = dummyTextures.get(dummy.image);
                if (texture == null) {
                    GLES30.glGenTextures(1, handle, 0);
                    texture = handle[0];
                    dummyTextures.put(dummy.image, texture);
                    uploadTexture(texture, dummy.image);
                }
                GLES30.glBindTexture(GLES30.GL_TEXTURE_2D, texture);
                float halfWidth = dummy.height * dummy.image.getWidth() / dummy.image.getHeight() * .5f;
                GLES30.glUniform4f(dummyPosition, dummy.x, dummy.y, dummy.z, dummy.height);
                GLES30.glUniform2f(dummyRight, halfWidth * rightX, halfWidth * rightZ);
                GLES30.glDrawArrays(GLES30.GL_TRIANGLE_STRIP, 0, 4);
            }
            GLES30.glUniform4f(dummyPosition, 0, 0, 0, 0);
        }

        private void setNearbyLamps(Camera camera, PlayerFocus focus, float daylight) {
            float[] positions = lamps;
            float strength = clamp((.78f - daylight) * 2.8f, 0, 1);
            PlayerFocus center = camera.center(focus);
            if (positions == null || center == null || camera.zoom <= 1.5f || strength == 0) {
                GLES30.glUniform1i(lampCount, 0);
                return;
            }
            Arrays.fill(lampDistances, 32 * 32);
            int count = 0;
            for (int i = 0; i < positions.length; i += 3) {
                float dx = positions[i] - center.x, dy = positions[i + 1] - center.y, dz = positions[i + 2] - center.z;
                float distance = dx * dx + dy * dy + dz * dz;
                for (int slot = 0; slot < lampDistances.length; slot++) {
                    if (distance >= lampDistances[slot]) continue;
                    int shift = lampDistances.length - slot - 1;
                    System.arraycopy(lampDistances, slot, lampDistances, slot + 1, shift);
                    System.arraycopy(nearbyLamps, 3 * slot, nearbyLamps, 3 * (slot + 1), 3 * shift);
                    lampDistances[slot] = distance;
                    System.arraycopy(positions, i, nearbyLamps, 3 * slot, 3);
                    count = Math.min(lampDistances.length, count + 1);
                    break;
                }
            }
            GLES30.glUniform1i(lampCount, count);
            if (count > 0) {
                GLES30.glUniform3fv(lampPositions, count, nearbyLamps, 0);
                GLES30.glUniform1f(lampStrength, strength);
            }
        }

        private void setCutaway(float[] matrix, Camera camera, PlayerFocus focus) {
            if (!clearForeground || focus == null || camera.zoom <= 1.5f) {
                GLES30.glUniform4f(cutaway, 0, 0, 0, 0);
                return;
            }
            float x = focus.x, y = focus.y + .75f, z = focus.z;
            float w = matrix[3]*x + matrix[7]*y + matrix[11]*z + matrix[15];
            if (w <= 0) {
                GLES30.glUniform4f(cutaway, 0, 0, 0, 0);
                return;
            }
            float screenX = (matrix[0]*x + matrix[4]*y + matrix[8]*z + matrix[12]) / w;
            float screenY = (matrix[1]*x + matrix[5]*y + matrix[9]*z + matrix[13]) / w;
            float depth = (matrix[2]*x + matrix[6]*y + matrix[10]*z + matrix[14]) / w;
            float radius = Math.min(width, height) * .26f * Math.min(1, (camera.zoom - 1.5f) / 1.2f);
            GLES30.glUniform4f(cutaway, (screenX + 1) * width * .5f, (screenY + 1) * height * .5f,
                    (depth + 1) * .5f, radius);
            GLES30.glUniform1f(cutFloor, focus.y - .5f);
        }

        private float oceanChannel(int channel) {
            return (float) Math.pow((channel & 255) / 255f, MAP_GAMMA);
        }

        private void stop(Exception failure) {
            stopped = true;
            visible = null;
            android.util.Log.e("PrecursorTerrain", "Terrain view unavailable", failure);
            post(failed);
        }

        private int uploadedRoutes;

        private void loadVisibleTransitions(PrecursorTransition[] routes, int visibleRoutes) throws IOException {
            int missing = visibleRoutes & ~uploadedRoutes;
            if (missing == 0) return;
            for (int i = 0; i < routes.length; i++) {
                int route = 1 << i;
                if ((missing & route) == 0) continue;
                int first = parts.size();
                loadLayer(PrecursorTrackingView.TRANSITION_ROOT + routes[i].name + ".pnj4", true, true);
                for (int j = first; j < parts.size(); j++) parts.get(j).routeMask = route;
                uploadedRoutes |= route;
            }
            parts.sort(Comparator.comparing(part -> part.blend));
        }

        private void load(String path) throws IOException {
            uploadedRoutes = 0;
            GLES30.glDeleteTextures(textures.length, textures, 0);
            for (Part part : parts) {
                GLES30.glDeleteBuffers(2, part.buffers, 0);
                handle[0] = part.vao;
                GLES30.glDeleteVertexArrays(1, handle, 0);
            }
            parts.clear();
            textures = new int[0];
            try (DataInputStream data = new DataInputStream(new BufferedInputStream(
                    GameAssetOpener.open(getContext().getAssets(), ROOT + path)))) {
                bounds = readBounds(data);
                loadParts(data);
            }
            String name = path.substring(path.lastIndexOf('/') + 1);
            loadLayer(PrecursorTrackingView.LIQUID_ROOT + name, false);
            loadLayer(PrecursorTrackingView.STRUCTURE_ROOT + name, false);
            loadLayer(PrecursorTrackingView.TRANSITION_ROOT + name, true);
            parts.sort(Comparator.comparing(part -> part.blend));
            GLES30.glBindVertexArray(0);
            uploaded = path;
        }

        private void loadLayer(String path, boolean transition) throws IOException {
            loadLayer(path, transition, false);
        }

        private void loadLayer(String path, boolean transition, boolean sharedTextures) throws IOException {
            InputStream input;
            try {
                input = getContext().getAssets().open(path);
            } catch (FileNotFoundException absent) {
                if (sharedTextures) throw absent;
                return;
            }
            try (DataInputStream data = new DataInputStream(new BufferedInputStream(input))) {
                float[] layerBounds = readBounds(data, sharedTextures ? 0x504e4a34 : 0x504e4a33);
                if (!transition) {
                    for (int axis : new int[]{0, 2, 3, 5}) {
                        if (Math.abs(bounds[axis] - layerBounds[axis]) > .001f)
                            throw new IOException("Terrain layer bounds do not match " + path);
                    }
                }
                int first = parts.size();
                loadParts(data, sharedTextures);
                if (transition) for (int i = first; i < parts.size(); i++) parts.get(i).transitionBounds = layerBounds;
            }
        }

        private float[] readBounds(DataInputStream data) throws IOException {
            return readBounds(data, 0x504e4a33);
        }

        private float[] readBounds(DataInputStream data, int magic) throws IOException {
            if (data.readInt() != magic) throw new IOException("Terrain header");
            float[] extent = new float[6];
            for (int i = 0; i < extent.length; i++) extent[i] = real(data);
            if (extent[3] <= extent[0] || extent[5] <= extent[2] || extent[4] < extent[1])
                throw new IOException("Terrain bounds");
            return extent;
        }

        private void loadParts(DataInputStream data) throws IOException {
            loadParts(data, false);
        }

        private void loadParts(DataInputStream data, boolean sharedTextures) throws IOException {
            int textureCount = bounded(data, 0, 1024);
            int partCount = bounded(data, 1, 4096);
            int textureBase = textures.length;
            textures = Arrays.copyOf(textures, textureBase + textureCount + 1);
            GLES30.glGenTextures(textureCount + 1, textures, textureBase);
            for (int i = 0; i <= textureCount; i++) {
                Bitmap texture;
                if (i == 0) {
                    texture = Bitmap.createBitmap(1, 1, Bitmap.Config.ARGB_8888);
                    texture.eraseColor(0xffffffff);
                } else {
                    BitmapFactory.Options options = new BitmapFactory.Options();
                    options.inPremultiplied = false;
                    if (sharedTextures) {
                        byte[] key = new byte[32];
                        data.readFully(key);
                        StringBuilder name = new StringBuilder(64);
                        for (byte value : key) {
                            name.append(Character.forDigit(value >>> 4 & 15, 16));
                            name.append(Character.forDigit(value & 15, 16));
                        }
                        try (InputStream image = getContext().getAssets().open(
                                PrecursorTrackingView.TRANSITION_ROOT + "textures/" + name + ".png")) {
                            texture = BitmapFactory.decodeStream(image, null, options);
                        }
                    } else {
                        byte[] bytes = new byte[bounded(data, 1, 8 * 1024 * 1024)];
                        data.readFully(bytes);
                        texture = BitmapFactory.decodeByteArray(bytes, 0, bytes.length, options);
                    }
                    if (texture == null || texture.getWidth() > 4096 || texture.getHeight() > 4096)
                        throw new IOException("Terrain texture");
                }
                uploadTexture(textures[textureBase + i], texture);
                texture.recycle();
            }
            for (int i = 0; i < partCount; i++) {
                int vertexCount = bounded(data, 3, 600000);
                int indexCount = bounded(data, 3, 4000000);
                int texture = textureBase + bounded(data, -1, textureCount - 1) + 1;
                int wrapU = integer(data), wrapV = integer(data);
                boolean blend = bounded(data, 0, 1) == 1;
                float cutoff = real(data);
                float[] factor = {real(data), real(data), real(data), real(data)};
                ByteBuffer vertices = buffer(data, vertexCount * 36);
                ByteBuffer indices = buffer(data, indexCount * 4);
                if (indexCount % 3 != 0) throw new IOException("Terrain triangles");
                for (int index = 0; index < indexCount; index++) {
                    int value = indices.getInt(index * 4);
                    if (value < 0 || value >= vertexCount) throw new IOException("Terrain vertex index");
                }
                int[] buffers = new int[2];
                GLES30.glGenBuffers(2, buffers, 0);
                GLES30.glGenVertexArrays(1, handle, 0);
                GLES30.glBindVertexArray(handle[0]);
                GLES30.glBindBuffer(GLES30.GL_ARRAY_BUFFER, buffers[0]);
                GLES30.glBufferData(GLES30.GL_ARRAY_BUFFER, vertices.remaining(), vertices, GLES30.GL_STATIC_DRAW);
                GLES30.glBindBuffer(GLES30.GL_ELEMENT_ARRAY_BUFFER, buffers[1]);
                GLES30.glBufferData(GLES30.GL_ELEMENT_ARRAY_BUFFER, indices.remaining(), indices, GLES30.GL_STATIC_DRAW);
                for (int attribute = 0; attribute < 3; attribute++) {
                    int components = attribute == 0 ? 3 : attribute == 1 ? 2 : 4;
                    int offset = attribute == 0 ? 0 : attribute == 1 ? 12 : 20;
                    GLES30.glEnableVertexAttribArray(attribute);
                    GLES30.glVertexAttribPointer(attribute, components, GLES30.GL_FLOAT, false, 36, offset);
                }
                parts.add(new Part(handle[0], buffers, indexCount, texture, wrapU, wrapV, cutoff, factor, blend));
            }
            if (data.read() != -1 || GLES30.glGetError() != GLES30.GL_NO_ERROR)
                throw new IOException("Terrain upload incomplete");
        }
    }

    private static void uploadTexture(int handle, Bitmap texture) {
        GLES30.glBindTexture(GLES30.GL_TEXTURE_2D, handle);
        GLES30.glTexParameteri(GLES30.GL_TEXTURE_2D, GLES30.GL_TEXTURE_MIN_FILTER, GLES30.GL_LINEAR);
        GLES30.glTexParameteri(GLES30.GL_TEXTURE_2D, GLES30.GL_TEXTURE_MAG_FILTER, GLES30.GL_LINEAR);
        GLES30.glTexParameteri(GLES30.GL_TEXTURE_2D, GLES30.GL_TEXTURE_WRAP_S, GLES30.GL_CLAMP_TO_EDGE);
        GLES30.glTexParameteri(GLES30.GL_TEXTURE_2D, GLES30.GL_TEXTURE_WRAP_T, GLES30.GL_CLAMP_TO_EDGE);
        GLUtils.texImage2D(GLES30.GL_TEXTURE_2D, 0, texture, 0);
    }

    private static final class Framing {
        final float x, y, z, span, aspect, overviewDistance, fullDistance, farPlane;

        Framing(float[] bounds, float aspect) {
            this.aspect = aspect;
            x = (bounds[0] + bounds[3]) * .5f;
            y = bounds[1] + (bounds[4] - bounds[1]) * .4f;
            z = (bounds[2] + bounds[5]) * .5f;
            span = Math.max(bounds[3] - bounds[0], bounds[5] - bounds[2]);
            float vertical = (float) Math.tan(Math.toRadians(FIELD_OF_VIEW / 2)) * .96f;
            overviewDistance = fittedDistance(bounds, x, y, z, vertical, aspect);
            // Fit the scene's enclosing sphere at the widest zoom so any angle can show the whole map.
            float horizontalRadius = (float) Math.hypot(bounds[3] - x, bounds[5] - z);
            float radius = (float) Math.hypot(horizontalRadius, bounds[4] - y);
            float slope = vertical * Math.min(1, aspect);
            fullDistance = radius * (float) Math.hypot(1, 1 / slope);
            farPlane = Math.max(8 * span, fullDistance + 2 * radius);
        }

        float distance(float zoom) {
            if (zoom >= 1) return overviewDistance / zoom;
            float towardFull = (1 - zoom) / (1 - MIN_ZOOM);
            return overviewDistance + (fullDistance - overviewDistance) * towardFull;
        }
    }

    private static float[] cameraMatrix(Camera camera, PlayerFocus focus, Framing frame, float heading) {
        PlayerFocus center = camera.center(focus);
        float x = (center == null ? frame.x : center.x) + camera.x * frame.span;
        float y = center == null ? frame.y : center.y;
        float z = (center == null ? frame.z : center.z) + camera.z * frame.span;
        double yaw = Math.toRadians(heading), pitch = Math.toRadians(camera.pitch);
        float sinYaw = (float) Math.sin(yaw), cosYaw = (float) Math.cos(yaw);
        float sinPitch = (float) Math.sin(pitch), cosPitch = (float) Math.cos(pitch);
        float d = frame.distance(camera.zoom);
        float ex = x + d * cosPitch * sinYaw;
        float ey = y + d * sinPitch;
        float ez = z + d * cosPitch * cosYaw;
        float[] view = new float[16], projection = new float[16], matrix = new float[16];
        Matrix.setLookAtM(view,0,ex,ey,ez,x,y,z,0,1,0);
        Matrix.perspectiveM(projection,0,FIELD_OF_VIEW,frame.aspect,d/200,frame.farPlane);
        // Crop the overview without changing its perspective. Pinching out restores the full fit.
        float crop = OVERVIEW_CROP * Math.min(1, camera.zoom);
        projection[0] *= crop;
        projection[5] *= crop;
        Matrix.multiplyMM(matrix,0,projection,0,view,0);
        return matrix;
    }

    private static float fittedDistance(float[] bounds, float centerX, float centerY, float centerZ,
            float vertical, float aspect) {
        // Keep the overview crop at the default angle as the reference for every heading.
        double yaw = Math.toRadians(OVERVIEW_YAW), pitch = Math.toRadians(OVERVIEW_PITCH);
        float sinYaw = (float) Math.sin(yaw), cosYaw = (float) Math.cos(yaw);
        float sinPitch = (float) Math.sin(pitch), cosPitch = (float) Math.cos(pitch);
        float horizontal = vertical * aspect;
        float distance = 0;
        for (int corner = 0; corner < 8; corner++) {
            float x = bounds[(corner & 1) == 0 ? 0 : 3] - centerX;
            float y = bounds[(corner & 2) == 0 ? 1 : 4] - centerY;
            float z = bounds[(corner & 4) == 0 ? 2 : 5] - centerZ;
            float horizontalDepth = sinYaw * x + cosYaw * z;
            float screenX = cosYaw * x - sinYaw * z;
            float screenY = cosPitch * y - sinPitch * horizontalDepth;
            float depth = sinPitch * y + cosPitch * horizontalDepth;
            distance = Math.max(distance, depth + Math.max(Math.abs(screenX) / horizontal,
                    Math.abs(screenY) / vertical));
        }
        return distance;
    }

    private static int integer(DataInputStream data) throws IOException { return Integer.reverseBytes(data.readInt()); }
    private static float real(DataInputStream data) throws IOException {
        float value = Float.intBitsToFloat(integer(data));
        if (!Float.isFinite(value)) throw new IOException("Nonfinite terrain value");
        return value;
    }
    private static int bounded(DataInputStream data, int min, int max) throws IOException {
        int value = integer(data);
        if (value < min || value > max) throw new IOException("Terrain section size");
        return value;
    }
    private static ByteBuffer buffer(DataInputStream data, int bytes) throws IOException {
        ByteBuffer target = ByteBuffer.allocateDirect(bytes).order(ByteOrder.LITTLE_ENDIAN);
        byte[] block = new byte[Math.min(65536, bytes)];
        while (target.hasRemaining()) {
            int size = Math.min(block.length, target.remaining());
            data.readFully(block, 0, size);
            target.put(block, 0, size);
        }
        target.flip();
        return target;
    }

    private static int program() {
        String vertex = "#version 300 es\n"
                + "layout(location=0) in vec3 p; layout(location=1) in vec2 t; layout(location=2) in vec4 c;"
                + "uniform mat4 mvp; uniform vec4 dummy_position; uniform vec2 dummy_right;"
                + "out vec3 world; out vec2 uv; out vec4 color;"
                + "void main(){ world=p; uv=t; color=c;"
                + "if(dummy_position.w>0.0){"
                + "float x=float(gl_VertexID&1); float y=float(gl_VertexID>>1);"
                + "world=dummy_position.xyz+vec3((2.0*x-1.0)*dummy_right.x,"
                + "y*dummy_position.w,(2.0*x-1.0)*dummy_right.y); uv=vec2(x,1.0-y); color=vec4(1.0);}"
                + "gl_Position=mvp*vec4(world,1.0); }";
        String fragment = "#version 300 es\nprecision highp float;"
                + "uniform sampler2D tex; uniform vec4 bounds,factor; uniform ivec2 wrap_mode;"
                + "uniform vec2 alpha_rule; uniform vec3 ambient; uniform vec4 cutaway; uniform float cut_floor; uniform vec3 lamps[4]; uniform int lamp_count; uniform float lamp_strength; in vec3 world; in vec2 uv; in vec4 color; out vec4 result;"
                + "float address(float x,int mode){if(mode==33071)return clamp(x,0.0,0.999999);"
                + "if(mode==33648)return 1.0-abs(mod(x,2.0)-1.0);return fract(x);}"
                + "void main(){vec3 surface=cross(dFdx(world),dFdy(world));"
                + "bool steepSurface=surface.y*surface.y<0.36*dot(surface,surface);"
                + "if(world.x<bounds.x||world.z<bounds.y||world.x>bounds.z||world.z>bounds.w)discard;"
                + "if(cutaway.w>0.0 && steepSurface && gl_FragCoord.z<cutaway.z && world.y>cut_floor){"
                + "float dist=distance(gl_FragCoord.xy,cutaway.xy)/cutaway.w;"
                + "if(dist<0.78 || (dist<1.0 && fract(dot(mod(floor(gl_FragCoord.xy),4.0),"
                + "vec2(0.25,0.625)))>smoothstep(0.78,1.0,dist)))discard;}"
                + "vec4 c=texture(tex,vec2(address(uv.x,wrap_mode.x),address(uv.y,wrap_mode.y)))*factor*color;"
                + "if(c.a<alpha_rule.x)discard;float warmth=0.0;"
                + "for(int i=0;i<lamp_count;i++){vec3 d=world-lamps[i];"
                + "float falloff=max(0.0,1.0-dot(d,d)/64.0);warmth=max(warmth,falloff*falloff);}"
                + "vec3 lighting=ambient+warmth*lamp_strength*vec3(0.8,0.53,0.23);"
                + "result=vec4(pow(max(vec3(0.0),c.rgb),vec3(" + MAP_GAMMA + "))*lighting,"
                + "alpha_rule.y>0.0?clamp(c.a,0.0,1.0):1.0);}";
        int vs = shader(GLES30.GL_VERTEX_SHADER, vertex), fs = shader(GLES30.GL_FRAGMENT_SHADER, fragment);
        int p = GLES30.glCreateProgram();
        GLES30.glAttachShader(p, vs);
        GLES30.glAttachShader(p, fs);
        GLES30.glLinkProgram(p);
        GLES30.glDeleteShader(vs);
        GLES30.glDeleteShader(fs);
        int[] okay = new int[1];
        GLES30.glGetProgramiv(p, GLES30.GL_LINK_STATUS, okay, 0);
        if (okay[0] == 0) throw new IllegalStateException(GLES30.glGetProgramInfoLog(p));
        return p;
    }

    private static int shader(int kind, String text) {
        int id = GLES30.glCreateShader(kind);
        GLES30.glShaderSource(id, text);
        GLES30.glCompileShader(id);
        int[] okay = new int[1];
        GLES30.glGetShaderiv(id, GLES30.GL_COMPILE_STATUS, okay, 0);
        if (okay[0] == 0) throw new IllegalStateException(GLES30.glGetShaderInfoLog(id));
        return id;
    }

    private static final class Part {
        final int vao, indices, texture, wrapU, wrapV;
        final int[] buffers;
        final float cutoff;
        final float[] factor;
        final boolean blend;
        float[] transitionBounds;
        int routeMask;

        Part(int vao, int[] buffers, int indices, int texture, int wrapU, int wrapV,
                float cutoff, float[] factor, boolean blend) {
            this.vao = vao; this.buffers = buffers; this.indices = indices; this.texture = texture;
            this.wrapU = wrapU; this.wrapV = wrapV; this.cutoff = cutoff; this.factor = factor; this.blend = blend;
        }
    }
}
