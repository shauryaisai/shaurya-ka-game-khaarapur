package io.github.shauryaisai.khaarapur;

import android.app.Activity;
import android.content.ContentValues;
import android.graphics.Color;
import android.net.Uri;
import android.os.Build;
import android.os.Bundle;
import android.os.Environment;
import android.os.VibrationEffect;
import android.os.Vibrator;
import android.provider.MediaStore;
import android.util.Base64;
import android.util.Log;
import android.view.View;
import android.view.WindowManager;
import android.webkit.ConsoleMessage;
import android.webkit.JavascriptInterface;
import android.webkit.RenderProcessGoneDetail;
import android.webkit.WebChromeClient;
import android.webkit.WebResourceRequest;
import android.webkit.WebResourceResponse;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.Toast;
import java.io.ByteArrayInputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.OutputStream;

/** Shows the game full screen. Every file comes from inside the app, so it works without internet. */
public class MainActivity extends Activity {
  private static final String HOST = "khaarapur.localhost";
  private WebView web;
  private long lastBack;

  @Override protected void onCreate(Bundle state) {
    super.onCreate(state);
    getWindow().addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);
    web = new WebView(this);
    web.setBackgroundColor(Color.BLACK);
    WebSettings s = web.getSettings();
    s.setJavaScriptEnabled(true);
    s.setDomStorageEnabled(true);
    s.setMediaPlaybackRequiresUserGesture(false);
    s.setAllowFileAccess(false);
    s.setAllowContentAccess(false);
    s.setTextZoom(100);
    web.addJavascriptInterface(new Haptic(this, (Vibrator) getSystemService(VIBRATOR_SERVICE)), "Haptic");
    web.setWebChromeClient(new WebChromeClient() {
      @Override public boolean onConsoleMessage(ConsoleMessage m) {
        Log.i("Khaarapur", m.messageLevel() + " " + m.message() + " @" + m.lineNumber());
        return true;
      }
    });
    web.setWebViewClient(new WebViewClient() {
      @Override public WebResourceResponse shouldInterceptRequest(WebView v, WebResourceRequest r) {
        return HOST.equals(r.getUrl().getHost()) ? open(r.getUrl().getPath()) : missing();
      }
      @Override public boolean shouldOverrideUrlLoading(WebView v, WebResourceRequest r) {
        return !HOST.equals(r.getUrl().getHost());
      }
      @Override public boolean onRenderProcessGone(WebView v, RenderProcessGoneDetail d) {
        Log.e("Khaarapur", "renderer gone");
        web = null;
        v.destroy();
        recreate();
        return true;
      }
    });
    setContentView(web);
    hideBars();
    web.loadUrl("https://" + HOST + "/index.html");
  }

  /** The game calls this for crashes, blows, blasts and button presses. Only files from this app are ever loaded. */
  private static final class Haptic {
    private final Activity a;
    private final Vibrator v;
    Haptic(Activity a, Vibrator v) { this.a = a; this.v = v; }
    @JavascriptInterface public void buzz(int ms, int strength) {
      if (v == null || !v.hasVibrator()) return;
      v.vibrate(VibrationEffect.createOneShot(Math.max(1, Math.min(ms, 500)), Math.max(1, Math.min(strength, 255))));
    }
    /** Saves a picture from the camera in the game. On Android 8 and 9 it goes to the folder of the app, which needs no permission. */
    @JavascriptInterface public void photo(String data, String name) {
      try {
        byte[] b = Base64.decode(data, Base64.DEFAULT);
        String n = name.replaceAll("[^A-Za-z0-9._-]", "");
        if (Build.VERSION.SDK_INT >= 29) {
          ContentValues c = new ContentValues();
          c.put(MediaStore.MediaColumns.DISPLAY_NAME, n);
          c.put(MediaStore.MediaColumns.MIME_TYPE, "image/jpeg");
          c.put(MediaStore.MediaColumns.RELATIVE_PATH, "Pictures/Shahdara");
          Uri u = a.getContentResolver().insert(MediaStore.Images.Media.EXTERNAL_CONTENT_URI, c);
          if (u == null) throw new IOException("no place for the picture");
          try (OutputStream o = a.getContentResolver().openOutputStream(u)) { o.write(b); }
        } else {
          try (OutputStream o = new FileOutputStream(new File(a.getExternalFilesDir(Environment.DIRECTORY_PICTURES), n))) { o.write(b); }
        }
      } catch (Exception e) {
        Log.e("Khaarapur", "photo not saved", e);
      }
    }
  }

  private static WebResourceResponse missing() {
    return new WebResourceResponse("text/plain", "utf-8", 404, "Not Found", null, new ByteArrayInputStream(new byte[0]));
  }

  private WebResourceResponse open(String path) {
    String f = path == null || path.length() < 2 ? "index.html" : path.substring(1);
    if (f.contains("..")) return missing();
    String t = f.endsWith(".html") ? "text/html" : f.endsWith(".json") ? "application/json" : f.endsWith(".jpg") ? "image/jpeg"
        : f.endsWith(".png") ? "image/png" : f.endsWith(".mp3") ? "audio/mpeg" : f.endsWith(".css") ? "text/css"
        : f.endsWith(".ttf") ? "font/ttf" : "application/octet-stream";
    try {
      return new WebResourceResponse(t, t.startsWith("text") || t.endsWith("json") ? "utf-8" : null, getAssets().open("www/" + f));
    } catch (IOException e) {
      return missing();
    }
  }

  @SuppressWarnings("deprecation") private void hideBars() {
    getWindow().getDecorView().setSystemUiVisibility(View.SYSTEM_UI_FLAG_IMMERSIVE_STICKY | View.SYSTEM_UI_FLAG_FULLSCREEN
        | View.SYSTEM_UI_FLAG_HIDE_NAVIGATION | View.SYSTEM_UI_FLAG_LAYOUT_STABLE
        | View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN | View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION);
  }

  @Override public void onWindowFocusChanged(boolean on) {
    super.onWindowFocusChanged(on);
    if (on) hideBars();
  }

  @Override protected void onPause() {
    if (web != null) {
      web.evaluateJavascript("try{KH.snd.ctx&&KH.snd.ctx.suspend()}catch(e){}", null);
      web.onPause();
    }
    super.onPause();
  }

  @Override protected void onResume() {
    super.onResume();
    if (web != null) {
      web.onResume();
      web.evaluateJavascript("try{KH.snd.ctx&&KH.snd.ctx.resume()}catch(e){}", null);
    }
  }

  @Override protected void onDestroy() {
    if (web != null) web.destroy();
    web = null;
    super.onDestroy();
  }

  /** Back opens or closes the pause screen; twice quickly leaves the game. */
  @SuppressWarnings("deprecation") @Override public void onBackPressed() {
    long now = System.currentTimeMillis();
    if (now - lastBack < 2000) { finish(); return; }
    lastBack = now;
    Toast.makeText(this, "Press back again to exit", Toast.LENGTH_SHORT).show();
    if (web != null) web.evaluateJavascript("dispatchEvent(new KeyboardEvent('keydown',{code:'Escape'}))", null);
  }
}
