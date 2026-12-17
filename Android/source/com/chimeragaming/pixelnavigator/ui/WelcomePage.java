package com.chimeragaming.pixelnavigator.ui;

import android.app.Activity;
import android.graphics.Color;
import android.graphics.Matrix;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.ImageView;
import java.util.ArrayList;
import java.util.List;

public final class WelcomePage extends FrameLayout {
    private final ImageView artwork;
    private final List<Button> actions;
    private final int imageWidth;
    private final int imageHeight;

    public static View create(Activity activity, View oldRoot) {
        List<Button> actions = new ArrayList<>();
        findButtons(oldRoot, actions);
        return new WelcomePage(activity, actions);
    }

    private static void findButtons(View view, List<Button> actions) {
        if (view instanceof Button) actions.add((Button) view);
        if (view instanceof ViewGroup) {
            ViewGroup group = (ViewGroup) view;
            for (int index = 0; index < group.getChildCount(); index++) {
                findButtons(group.getChildAt(index), actions);
            }
        }
    }

    private WelcomePage(Activity activity, List<Button> actions) {
        super(activity);
        this.actions = actions;
        setBackgroundColor(Color.rgb(2, 7, 17));
        artwork = new ImageView(activity);
        boolean bottom = activity.getWindowManager().getDefaultDisplay().getDisplayId() != 0;
        artwork.setImageResource(getResources().getIdentifier(bottom ? "welcome_pixelnavigator_bottom" : "welcome_pixelnavigator",
                "drawable", activity.getPackageName()));
        artwork.setScaleType(ImageView.ScaleType.MATRIX);
        artwork.setContentDescription("Welcome to PixelNavigator. Open beta. PixelNavigator is being tested across ROM hacks, game versions, and emulator builds. Map and sprite data can vary between ROMs.");
        imageWidth = artwork.getDrawable().getIntrinsicWidth();
        imageHeight = artwork.getDrawable().getIntrinsicHeight();
        addView(artwork, new LayoutParams(-1, -1));
        for (Button action : actions) {
            ((ViewGroup) action.getParent()).removeView(action);
            action.setContentDescription(action.getText());
            action.setText("");
            action.setBackgroundColor(Color.TRANSPARENT);
            action.setMinimumHeight(0);
            action.setMinHeight(0);
            action.setPadding(0, 0, 0, 0);
            addView(action, new LayoutParams(1, 1));
        }
        SetupPageClose.add(activity, this, () -> activity.finish());
    }

    @Override
    protected void onMeasure(int widthSpec, int heightSpec) {
        int width = MeasureSpec.getSize(widthSpec);
        int height = MeasureSpec.getSize(heightSpec);
        float scale = Math.min((float) width / imageWidth, (float) height / imageHeight);
        int left = Math.round((width - imageWidth * scale) / 2);
        int top = Math.round((height - imageHeight * scale) / 2);
        boolean bottom = ((Activity) getContext()).getWindowManager().getDefaultDisplay().getDisplayId() != 0;
        Matrix matrix = new Matrix();
        matrix.setScale(scale, scale);
        matrix.postTranslate(left, top);
        artwork.setImageMatrix(matrix);
        for (int index = 0; index < actions.size(); index++) {
            LayoutParams target = (LayoutParams) actions.get(index).getLayoutParams();
            target.leftMargin = left + Math.round((bottom ? imageWidth * 360f / 1344f : 528) * scale);
            target.topMargin = top + Math.round((bottom ? imageHeight * (index == 0 ? 711f : 797f) / 1172f : (index == 0 ? 574 : 658)) * scale);
            target.width = Math.round((bottom ? imageWidth * 625f / 1344f : 610) * scale);
            target.height = Math.round((bottom ? imageHeight * 74f / 1172f : 72) * scale);
        }
        super.onMeasure(widthSpec, heightSpec);
    }
}
