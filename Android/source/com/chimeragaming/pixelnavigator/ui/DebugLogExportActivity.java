package com.chimeragaming.pixelnavigator.ui;

import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.widget.Toast;

import java.io.IOException;
import java.io.OutputStream;
import java.nio.charset.StandardCharsets;
import java.util.concurrent.Executor;
import java.util.concurrent.Executors;

public final class DebugLogExportActivity extends Activity {
    static final String EXTRA_NAME = "name";
    static final String EXTRA_TEXT = "text";
    private static final int CREATE_LOG = 1;
    private static final Executor DISK = Executors.newSingleThreadExecutor();

    @Override protected void onCreate(Bundle state) {
        super.onCreate(state);
        if (state != null) return;
        try {
            startActivityForResult(new Intent(Intent.ACTION_CREATE_DOCUMENT)
                    .addCategory(Intent.CATEGORY_OPENABLE)
                    .setType("text/plain")
                    .putExtra(Intent.EXTRA_TITLE, getIntent().getStringExtra(EXTRA_NAME)), CREATE_LOG);
        } catch (ActivityNotFoundException unavailable) {
            DebugLog.failure("Debug log file picker", unavailable);
            result("No file picker is available to save the debug log.");
        }
    }

    @Override protected void onActivityResult(int request, int code, Intent data) {
        super.onActivityResult(request, code, data);
        if (request != CREATE_LOG) return;
        if (code != RESULT_OK || data == null || data.getData() == null) {
            finish();
            return;
        }
        Uri destination = data.getData();
        String text = getIntent().getStringExtra(EXTRA_TEXT);
        DISK.execute(() -> {
            String message;
            try (OutputStream out = getContentResolver().openOutputStream(destination, "wt")) {
                if (out == null || text == null) throw new IOException("Debug log is unavailable");
                out.write(text.getBytes(StandardCharsets.UTF_8));
                message = "Debug log saved.";
            } catch (IOException | SecurityException | IllegalArgumentException failed) {
                DebugLog.failure("Debug log export", failed);
                message = "Could not save the debug log. Choose another folder and try again.";
            }
            String outcome = message;
            runOnUiThread(() -> result(outcome));
        });
    }

    private void result(String message) {
        Toast.makeText(this, message, Toast.LENGTH_LONG).show();
        finish();
    }
}
