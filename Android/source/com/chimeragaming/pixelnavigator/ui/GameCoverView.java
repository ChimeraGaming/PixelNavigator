package com.chimeragaming.pixelnavigator.ui;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.view.View;
import android.widget.ImageView;
import java.io.InputStream;
import java.util.HashMap;
import java.util.Map;

public final class GameCoverView extends View {
    private final Drawable artwork;
    private final Bitmap suppliedArtwork;
    private final String title;
    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Rect bounds = new Rect();
    private final boolean alreadyBoxed;
    private final boolean dreamstone;
    private final boolean eclatPourpre;
    private final boolean monomyth;
    private final boolean blankCover;
    private final boolean nativeTitleCover;
    private static Bitmap sleeve;
    private static final Map<String, Bitmap> suppliedArtCache = new HashMap<>();

    private GameCoverView(Context context, Drawable artwork, String gameId, String title) {
        super(context);
        this.artwork = artwork == null ? null : artwork.mutate();
        this.suppliedArtwork = suppliedArtwork(context, gameId);
        this.title = LibraryOrder.cardName(title);
        this.nativeTitleCover = gameId.equals("dragon_wars_nes");
        this.dreamstone = gameId.equals("pokemon_dreamstone_mysteries");
        this.eclatPourpre = gameId.equals("pokemon_eclat_pourpre");
        this.monomyth = gameId.equals("pokemon_monomyth");
        this.blankCover = gameId.equals("pokemon_sunset_edition") || gameId.equals("pokemon_water_blue") ||
                gameId.equals("pokemon_emerald_rogue") || gameId.equals("pokemon_palimpsest");
        this.alreadyBoxed = dreamstone || gameId.equals("mariomon") ||
                gameId.equals("pokemon_clover") || gameId.equals("pokemon_crown") ||
                gameId.equals("pokemon_crystal_awakening") ||
                gameId.equals("pokemon_elysium_part_a") || gameId.equals("pokemon_elysium_part_b") ||
                gameId.equals("pokemon_emerald_seaglass") || gameId.equals("pokemon_evolved") ||
                gameId.equals("pokemon_gaia") || gameId.equals("pokemon_glazed") ||
                gameId.equals("pokemon_hlw") || gameId.equals("pokemon_lazarus") ||
                gameId.equals("pokemon_odyssey") || gameId.equals("pokemon_radical_red") ||
                gameId.equals("pokemon_soulgold") || gameId.equals("pokemon_unbound");
        setContentDescription(title + " box art");
    }

    private static synchronized Bitmap sleeve(Context context) {
        if (sleeve != null) return sleeve;
        try (InputStream input = context.getAssets().open("shared/gba_box_sleeve_reference.png")) {
            sleeve = BitmapFactory.decodeStream(input);
        } catch (Exception unavailable) {
            // The cover remains blank when the supplied sleeve is unavailable.
        }
        return sleeve;
    }

    private static synchronized Bitmap suppliedArtwork(Context context, String gameId) {
        if (suppliedArtCache.containsKey(gameId)) return suppliedArtCache.get(gameId);
        Bitmap bitmap = null;
        String folder = (gameId.equals("final_fantasy_iii_nes") || gameId.equals("bards_tale_nes") || gameId.equals("might_and_magic_nes") || (gameId.startsWith("wizardry_") || gameId.equals("swords_and_serpents_nes") || gameId.equals("pool_of_radiance_nes") || gameId.equals("dragon_wars_nes"))) ? "shared/nes_box_art/" : "shared/gba_box_art/";
        try (InputStream input = context.getAssets().open(folder + gameId + ".png")) {
            bitmap = decodeArtwork(input, gameId);
        } catch (Exception unavailable) {
            try (InputStream input = context.getAssets().open(folder + gameId + ".jpg")) {
                bitmap = decodeArtwork(input, gameId);
            } catch (Exception missing) {
                // Games without supplied art keep their existing cover or empty sleeve.
            }
        }
        suppliedArtCache.put(gameId, bitmap);
        return bitmap;
    }

    private static Bitmap decodeArtwork(InputStream input, String gameId) {
        BitmapFactory.Options options = new BitmapFactory.Options();
        options.inScaled = false;
        if (gameId.equals("bards_tale_nes") || gameId.equals("might_and_magic_nes") || gameId.equals("wizardry_proving_grounds_nes")) options.inSampleSize = 2;
        return BitmapFactory.decodeStream(input, null, options);
    }

    public static View wrap(Context context, View image, String gameId, String title) {
        if (image instanceof ImageView && ((ImageView) image).getDrawable() != null)
            image.setBackgroundColor(Color.TRANSPARENT);
        if ((gameId.equals("final_fantasy_iii_nes") || gameId.equals("bards_tale_nes") || gameId.equals("might_and_magic_nes") || (gameId.startsWith("wizardry_") || gameId.equals("swords_and_serpents_nes") || gameId.equals("pool_of_radiance_nes") || gameId.equals("dragon_wars_nes"))) && image instanceof ImageView)
            return new GameCoverView(context, ((ImageView) image).getDrawable(), gameId, title);
        if (!gameId.startsWith("pokemon_") && !gameId.equals("mariomon") && !gameId.equals("breath_of_fire_ii_gba") && !gameId.equals("final_fantasy_i_ii_dawn_of_souls_mob22") && !gameId.equals("dragon_warrior_i_ii") && !gameId.equals("dragon_warrior_iii") && !gameId.equals("final_fantasy_iv_advance") && !gameId.equals("final_fantasy_v_advance") && !gameId.equals("final_fantasy_vi_advance") && !gameId.equals("zelda_a_link_to_the_past_gba")) return image;
        if (!(image instanceof ImageView)) return image;
        return new GameCoverView(context, ((ImageView) image).getDrawable(), gameId, title);
    }

    private Rect fittedBox(int width, int height) {
        float scale = Math.min((float) getWidth() / width, (float) getHeight() / height);
        int drawWidth = Math.max(1, Math.round(width * scale));
        int drawHeight = Math.max(1, Math.round(height * scale));
        int x = (getWidth() - drawWidth) / 2;
        int y = (getHeight() - drawHeight) / 2;
        bounds.set(x, y, x + drawWidth, y + drawHeight);
        return bounds;
    }

    @Override protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        int side = Math.min(getWidth(), getHeight());
        if (side <= 0) return;
        boolean monomythSheet = monomyth && suppliedArtwork != null &&
                suppliedArtwork.getWidth() == 3912 && suppliedArtwork.getHeight() == 1644;
        if (suppliedArtwork != null && !monomythSheet) {
            Rect source = eclatPourpre && suppliedArtwork.getWidth() == 480 && suppliedArtwork.getHeight() == 360
                    ? new Rect(60, 0, 420, 360) : null;
            int width = source == null ? suppliedArtwork.getWidth() : source.width();
            int height = source == null ? suppliedArtwork.getHeight() : source.height();
            paint.setFilterBitmap(!nativeTitleCover);
            paint.setStyle(Paint.Style.FILL);
            canvas.drawBitmap(suppliedArtwork, source, fittedBox(width, height), paint);
            return;
        }
        if (alreadyBoxed && !dreamstone && artwork != null && !blankCover &&
                artwork.getIntrinsicWidth() > 0 && artwork.getIntrinsicHeight() > 0) {
            artwork.setBounds(fittedBox(artwork.getIntrinsicWidth(), artwork.getIntrinsicHeight()));
            artwork.draw(canvas);
            return;
        }
        int left = (getWidth() - side) / 2;
        int top = (getHeight() - side) / 2;
        paint.setStyle(Paint.Style.FILL);
        paint.setColor(Color.rgb(9, 22, 36));
        canvas.drawRect(left, top, left + side, top + side, paint);

        if (monomyth && suppliedArtwork != null && suppliedArtwork.getWidth() == 3912 && suppliedArtwork.getHeight() == 1644) {
            int spine = Math.max(6, Math.round(side * 0.16f));
            int bodyWidth = side - spine;
            int sourceWidth = Math.min(1416, Math.round(1644f * bodyWidth / side));
            int sourceLeft = 2496 + (1416 - sourceWidth) / 2;
            paint.setFilterBitmap(true);
            canvas.drawBitmap(suppliedArtwork, new Rect(sourceLeft, 0, sourceLeft + sourceWidth, 1644),
                    new Rect(left + spine, top, left + side, top + side), paint);
            Bitmap suppliedSleeve = sleeve(getContext());
            if (suppliedSleeve != null) {
                paint.setFilterBitmap(false);
                canvas.drawBitmap(suppliedSleeve, new Rect(0, 0, 76, suppliedSleeve.getHeight()),
                        new Rect(left, top, left + spine, top + side), paint);
            }
        } else if (alreadyBoxed && artwork != null && !blankCover) {
            if (dreamstone) {
                canvas.save();
                canvas.clipRect(left, top, left + side, top + side);
                artwork.setBounds(left - Math.round(side * 0.255f),
                        top - Math.round(side * 0.125f),
                        left + Math.round(side * 1.445f),
                        top + Math.round(side * 1.295f));
                artwork.draw(canvas);
                canvas.restore();
            } else {
                int width = Math.max(1, artwork.getIntrinsicWidth());
                int height = Math.max(1, artwork.getIntrinsicHeight());
                float scale = Math.min((float) side / width, (float) side / height);
                int drawWidth = Math.round(width * scale);
                int drawHeight = Math.round(height * scale);
                int x = left + (side - drawWidth) / 2;
                int y = top + (side - drawHeight) / 2;
                artwork.setBounds(x, y, x + drawWidth, y + drawHeight);
                artwork.draw(canvas);
            }
        } else {
            int spine = Math.max(6, Math.round(side * 0.16f));

            int artLeft = left + spine + Math.max(1, side / 60);
            int artTop = top + Math.max(1, side / 60);
            int artRight = left + side - Math.max(1, side / 60);
            int artBottom = top + side - Math.max(1, side / 60);
            if (!blankCover && artwork != null && artwork.getIntrinsicWidth() > 0 && artwork.getIntrinsicHeight() > 0) {
                int availableWidth = artRight - artLeft;
                int availableHeight = artBottom - artTop;
                float scale = Math.min((float) availableWidth / artwork.getIntrinsicWidth(),
                        (float) availableHeight / artwork.getIntrinsicHeight());
                int drawWidth = Math.round(artwork.getIntrinsicWidth() * scale);
                int drawHeight = Math.round(artwork.getIntrinsicHeight() * scale);
                int x = artLeft + (availableWidth - drawWidth) / 2;
                int y = artTop + (availableHeight - drawHeight) / 2;
                artwork.setBounds(x, y, x + drawWidth, y + drawHeight);
                artwork.draw(canvas);
            }
            Bitmap suppliedSleeve = sleeve(getContext());
            if (suppliedSleeve != null) {
                paint.setStyle(Paint.Style.FILL);
                paint.setColor(Color.WHITE);
                paint.setFilterBitmap(false);
                canvas.drawBitmap(suppliedSleeve, new Rect(0, 0, 76, suppliedSleeve.getHeight()),
                        new Rect(left, top, left + spine, top + side), paint);
            }
        }
        bounds.set(left, top, left + side, top + side);
    }
}
