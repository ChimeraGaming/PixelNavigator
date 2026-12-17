package com.chimeragaming.pixelnavigator.ui;

import android.app.*;
import android.content.*;
import android.database.Cursor;
import android.graphics.*;
import android.net.Uri;
import android.provider.DocumentsContract;
import android.view.*;
import android.widget.*;
import java.io.*;
import java.net.*;
import java.util.*;
import java.util.concurrent.*;
import java.util.concurrent.atomic.AtomicBoolean;
import org.json.JSONObject;

/** RetroAchievements account setup and native RetroArch profile status. */
public final class RetroAchievementsLink {
    private static final String PREFS="pixelnavigator_achievements";
    private static final ExecutorService WORKER=Executors.newSingleThreadExecutor();
    private static final AtomicBoolean REFRESHING=new AtomicBoolean();
    private static final String[] OWNED={"pixelnavigator-wizardry.cfg","pixelnavigator-dragon-quest-iv.cfg"};
    private RetroAchievementsLink() {}
    private static android.content.SharedPreferences prefs(Context c){return c.getSharedPreferences(PREFS,0);}
    private static String target(Context c){String p=c.getSharedPreferences("pixelnavigator_settings",0).getString("retroarch_package","");
        for(String candidate:new String[]{p,"com.retroarch","com.retroarch.aarch64","com.retroarch.ra32"})
            if(candidate.matches("com\\.retroarch(?:\\.aarch64|\\.ra32)?")&&c.getPackageManager().getLaunchIntentForPackage(candidate)!=null)return candidate;
        return "";
    }
    private static String key(String pkg,String suffix){return pkg+"."+suffix;}
    public static View badge(Activity activity){Badge view=new Badge(activity);view.setTag("retroachievements_status");
        view.setOnClickListener(v->show(activity));view.setFocusable(true);view.setClickable(true);
        refresh(activity);return view;
    }
    public static View headerBadge(Activity activity){
        Badge view=(Badge)badge(activity);view.compact=true;return view;
    }
    private static String status(Context c){String pkg=target(c);return prefs(c).getString(key(pkg,"status"),"Not signed in");}
    private static boolean verified(Context c){return prefs(c).getBoolean(key(target(c),"verified"),false);}
    public static void attachSettings(Activity activity,LinearLayout body){
        LinearLayout row=new LinearLayout(activity);row.setGravity(Gravity.CENTER_VERTICAL);row.setPadding(dp(activity,12),dp(activity,8),dp(activity,12),dp(activity,8));
        row.setTag("retroachievements_settings");row.addView(badge(activity),new LinearLayout.LayoutParams(dp(activity,52),dp(activity,44)));
        LinearLayout text=new LinearLayout(activity);text.setOrientation(LinearLayout.VERTICAL);text.setPadding(dp(activity,12),0,0,0);
        TextView title=new TextView(activity);title.setText("RetroAchievements");title.setTextSize(16);title.setTextColor(Color.WHITE);text.addView(title);
        TextView detail=new TextView(activity);detail.setTag("retroachievements_detail");detail.setText(status(activity));detail.setTextColor(Color.rgb(166,180,197));detail.setTextSize(13);text.addView(detail);
        row.addView(text,new LinearLayout.LayoutParams(0,-2,1));TextView open=new TextView(activity);open.setTag("retroachievements_action");open.setText(verified(activity)?"ACCOUNT":"SIGN IN");open.setTextSize(12);open.setTextColor(Color.rgb(16,194,237));row.addView(open);
        LinearLayout right=new LinearLayout(activity);right.setGravity(Gravity.END);right.setOrientation(LinearLayout.VERTICAL);
        row.removeView(open);TextView count=new TextView(activity);count.setTag("retroachievements_counter");count.setGravity(Gravity.END);count.setTextColor(Color.rgb(16,194,237));count.setTextSize(12);count.setMaxLines(2);right.addView(count,new LinearLayout.LayoutParams(-1,-2));right.addView(open);TextView logout=new TextView(activity);logout.setTag("retroachievements_sign_out");logout.setText("SIGN OUT");logout.setTextSize(12);logout.setTextColor(Color.rgb(16,194,237));logout.setGravity(Gravity.RIGHT|Gravity.CENTER_VERTICAL);logout.setMinHeight(dp(activity,32));logout.setVisibility(verified(activity)||RetroAchievementsWeb.linked(activity)?View.VISIBLE:View.GONE);right.addView(logout);logout.setOnClickListener(v->confirmSignOut(activity));row.addView(right,new LinearLayout.LayoutParams(dp(activity,180),-2));
        RetroAchievementsView.summary(activity,count);
        row.setOnClickListener(v->show(activity));row.setFocusable(true);body.addView(row,new LinearLayout.LayoutParams(-1,-2));
    }
    public static void offerSetup(Activity activity,Runnable done){
        if(prefs(activity).getBoolean("setup_offered",false)){done.run();return;}
        prefs(activity).edit().putBoolean("setup_offered",true).apply();
        signIn(activity,done,true);
    }
    public static Dialog show(Activity activity){return signIn(activity,()->{},false);}
    private static Dialog signIn(Activity activity,Runnable done,boolean setup){
        Dialog dialog=new Dialog(activity);dialog.requestWindowFeature(Window.FEATURE_NO_TITLE);
        FrameLayout root=new FrameLayout(activity);root.setTag("ra_account_setup");root.setBackgroundColor(Color.rgb(2,7,17));
        ImageView background=new ImageView(activity);Bitmap artwork=BitmapFactory.decodeResource(activity.getResources(),activity.getResources().getIdentifier("retroarch_setup_background","drawable",activity.getPackageName()));if(artwork!=null)background.setImageBitmap(Bitmap.createBitmap(artwork,5,5,artwork.getWidth()-10,artwork.getHeight()-10));background.setScaleType(ImageView.ScaleType.FIT_XY);root.addView(background,new FrameLayout.LayoutParams(-1,-1));
        ScrollView scroll=new ScrollView(activity);scroll.setFillViewport(false);scroll.setVerticalScrollBarEnabled(false);LinearLayout form=new LinearLayout(activity);form.setGravity(Gravity.CENTER_HORIZONTAL);form.setOrientation(LinearLayout.VERTICAL);scroll.addView(form,new ScrollView.LayoutParams(-1,-2));
        int formWidth=Math.min(dp(activity,400),Math.round(activity.getResources().getDisplayMetrics().widthPixels*.86f));FrameLayout.LayoutParams content=new FrameLayout.LayoutParams(formWidth,-2,Gravity.CENTER);content.setMargins(0,dp(activity,58),0,dp(activity,56));root.addView(scroll,content);
        TextView title=new TextView(activity);title.setText("RETROACHIEVEMENTS");title.setTextSize(20);title.setTextColor(Color.WHITE);title.setGravity(Gravity.CENTER);form.addView(title,new LinearLayout.LayoutParams(-1,dp(activity,38)));
        TextView message=new TextView(activity);message.setText((setup?"Optional. ":"")+status(activity));message.setTextColor(Color.rgb(190,200,207));message.setTextSize(12);message.setGravity(Gravity.CENTER);form.addView(message,new LinearLayout.LayoutParams(-1,dp(activity,28)));
        LinearLayout loginRow=new LinearLayout(activity);loginRow.setGravity(Gravity.CENTER_VERTICAL);
        EditText username=input(activity,"Username",false);username.setTag("retroachievements_username");username.setText(prefs(activity).getString(key(target(activity),"display_user"),""));loginRow.addView(username,new LinearLayout.LayoutParams(0,dp(activity,44),1));
        EditText password=input(activity,"Password",true);password.setTag("retroachievements_password");loginRow.addView(password,new LinearLayout.LayoutParams(0,dp(activity,44),1));Button login=button(activity,"LOGIN");login.setTag("retroachievements_login");loginRow.addView(login,new LinearLayout.LayoutParams(dp(activity,76),dp(activity,44)));form.addView(loginRow,new LinearLayout.LayoutParams(-1,-2));
        TextView detail=new TextView(activity);detail.setTag("retroachievements_login_detail");detail.setText("Sign in to earn achievements in RetroArch.");detail.setTextColor(Color.rgb(190,200,207));detail.setTextSize(11);detail.setGravity(Gravity.CENTER);detail.setPadding(0,dp(activity,4),0,0);form.addView(detail,new LinearLayout.LayoutParams(-1,-2));
        TextView getKey=new TextView(activity);getKey.setTag("retroachievements_get_api");getKey.setText("GET WEB API KEY");getKey.setTextSize(12);getKey.setGravity(Gravity.CENTER);getKey.setTextColor(Color.rgb(16,194,237));getKey.setPadding(0,dp(activity,10),0,dp(activity,4));LinearLayout.LayoutParams apiSection=new LinearLayout.LayoutParams(-1,dp(activity,36));apiSection.topMargin=dp(activity,28);form.addView(getKey,apiSection);
        getKey.setOnClickListener(v->{try{activity.startActivity(new Intent(Intent.ACTION_VIEW,Uri.parse("https://retroachievements.org/settings?tab=applications")));}catch(Exception unavailable){message.setText("Open retroachievements.org/settings?tab=applications in your browser.");}});
        LinearLayout apiRow=new LinearLayout(activity);apiRow.setGravity(Gravity.CENTER_VERTICAL);EditText api=input(activity,RetroAchievementsWeb.linked(activity)?"Web API key (linked)":"Web API key",true);api.setTag("retroachievements_web_api");apiRow.addView(api,new LinearLayout.LayoutParams(0,dp(activity,44),1));Button verify=button(activity,"VERIFY");verify.setTag("retroachievements_verify_api");apiRow.addView(verify,new LinearLayout.LayoutParams(dp(activity,76),dp(activity,44)));form.addView(apiRow,new LinearLayout.LayoutParams(-1,-2));
        TextView apiDetail=new TextView(activity);apiDetail.setTag("retroachievements_api_detail");apiDetail.setText("Verify your Web API key to view achievements here.");apiDetail.setTextColor(Color.rgb(190,200,207));apiDetail.setTextSize(11);apiDetail.setGravity(Gravity.CENTER);apiDetail.setPadding(0,dp(activity,4),0,0);form.addView(apiDetail,new LinearLayout.LayoutParams(-1,-2));
        AtomicBoolean ended=new AtomicBoolean();Runnable finish=()->{if(ended.compareAndSet(false,true))done.run();};dialog.setOnDismissListener(d->{password.setText("");api.setText("");finish.run();});
        Button close=button(activity,"CLOSE");close.setTextColor(Color.WHITE);close.setTag("ra_account_setup_close");FrameLayout.LayoutParams closeSize=new FrameLayout.LayoutParams(dp(activity,92),dp(activity,44),Gravity.TOP|Gravity.RIGHT);closeSize.setMargins(0,dp(activity,14),dp(activity,18),0);root.addView(close,closeSize);close.setOnClickListener(v->dialog.dismiss());
        if(setup){Button proceed=button(activity,"CONTINUE");proceed.setTag("ra_account_setup_continue");FrameLayout.LayoutParams size=new FrameLayout.LayoutParams(dp(activity,170),dp(activity,44),Gravity.BOTTOM|Gravity.CENTER_HORIZONTAL);size.bottomMargin=dp(activity,14);root.addView(proceed,size);proceed.setOnClickListener(v->dialog.dismiss());}
        verify.setOnClickListener(v->{String user=username.getText().toString().trim(),personal=api.getText().toString().trim();if(user.isEmpty()||personal.isEmpty()){apiDetail.setText("Enter your username and Web API key.");return;}api.setText("");verify.setEnabled(false);apiDetail.setText("Verifying Web API key...");WORKER.execute(()->{try{if(!dialog.isShowing())return;RetroAchievementsWeb.verifyAndSave(activity,user,personal);activity.runOnUiThread(()->{if(dialog.isShowing()){apiDetail.setText("Web API key verified.");api.setHint("Web API key (linked)");}update(activity.getWindow().getDecorView());});}catch(Exception failed){activity.runOnUiThread(()->apiDetail.setText("Could not verify the Web API key. Check it and your connection."));}finally{activity.runOnUiThread(()->verify.setEnabled(true));}});});
        login.setOnClickListener(v->{String user=username.getText().toString().trim(),pass=password.getText().toString();if(user.isEmpty()||pass.isEmpty()){detail.setText("Enter your username and password.");return;}password.setText("");login.setEnabled(false);detail.setText("Signing in...");
            WORKER.execute(()->{try{String pkg=target(activity);Store store=new Store(activity,pkg);String source=Dq4RendererPolicy.text(store.read(store.main));if(source.isEmpty())throw new IOException("RetroArch folder missing");JSONObject response=request(user,pass,null);if(!response.optBoolean("Success",false))throw new IOException("Invalid credentials");String token=response.optString("Token",""),canonical=response.optString("User",user);if(token.isEmpty()||canonical.isEmpty())throw new IOException("No login token");if(!dialog.isShowing())return;
                source=Dq4RendererPolicy.set(source,"cheevos_enable","true");source=Dq4RendererPolicy.set(source,"cheevos_username",canonical);source=Dq4RendererPolicy.set(source,"cheevos_token",token);source=Dq4RendererPolicy.set(source,"cheevos_password","");
                synchronized(RetroAchievementsLink.class){RetroAchievementsPolicy.synchronize(store,store.names(),source);prefs(activity).edit().putBoolean(key(pkg,"initialized"),true).putBoolean(key(pkg,"pending"),false).putBoolean(key(pkg,"verified"),true).putString(key(pkg,"verified_fingerprint"),RetroAchievementsPolicy.fingerprint(source)).putLong(key(pkg,"verified_at"),System.currentTimeMillis()).putString(key(pkg,"display_user"),canonical).putString(key(pkg,"status"),"Signed in as "+canonical).apply();}
                activity.runOnUiThread(()->{message.setText("Signed in as "+canonical);username.setText(canonical);detail.setText("Signed in to RetroArch.");update(activity.getWindow().getDecorView());});
            }catch(Exception failed){activity.runOnUiThread(()->detail.setText("Could not sign in. Check your username, password, connection and RetroArch folder access."));}finally{activity.runOnUiThread(()->login.setEnabled(true));}});
        });
        dialog.setContentView(root);dialog.show();Window window=dialog.getWindow();window.setBackgroundDrawableResource(android.R.color.transparent);window.setLayout(-1,-1);window.addFlags(WindowManager.LayoutParams.FLAG_SECURE|WindowManager.LayoutParams.FLAG_FULLSCREEN);window.setSoftInputMode(WindowManager.LayoutParams.SOFT_INPUT_STATE_ALWAYS_HIDDEN|WindowManager.LayoutParams.SOFT_INPUT_ADJUST_RESIZE);return dialog;
    }
    private static EditText input(Activity a,String hint,boolean secret){EditText edit=new EditText(a);edit.setHint(hint);edit.setTextColor(Color.WHITE);edit.setHintTextColor(Color.rgb(166,180,197));edit.setTextSize(12);edit.setSingleLine(true);edit.setSaveEnabled(false);edit.setInputType(android.text.InputType.TYPE_CLASS_TEXT|(secret?android.text.InputType.TYPE_TEXT_VARIATION_PASSWORD:android.text.InputType.TYPE_TEXT_VARIATION_VISIBLE_PASSWORD));return edit;}
    private static Button button(Activity a,String title){Button button=new Button(a);button.setText(title);button.setTextSize(13);button.setTextColor(Color.rgb(16,194,237));button.setPadding(dp(a,6),0,dp(a,6),0);button.setMinWidth(0);button.setMinimumWidth(0);button.setBackgroundColor(Color.TRANSPARENT);return button;}
    private static void confirmSignOut(Activity activity){
        AlertDialog dialog=new AlertDialog.Builder(activity).setTitle("Sign out of RetroAchievements?").setNegativeButton("CANCEL",null).setPositiveButton("SIGN OUT",(d,which)->signOut(activity)).create();PopupTheme.show(dialog);
    }
    private static void signOut(Activity activity){
        WORKER.execute(()->{try{String pkg=target(activity);Store store=new Store(activity,pkg);String source=Dq4RendererPolicy.text(store.read(store.main));for(String name:new String[]{"cheevos_username","cheevos_token","cheevos_password"})source=Dq4RendererPolicy.set(source,name,"");
            synchronized(RetroAchievementsLink.class){RetroAchievementsPolicy.synchronize(store,store.names(),source);RetroAchievementsWeb.clear(activity);prefs(activity).edit().putBoolean(key(pkg,"verified"),false).putString(key(pkg,"verified_fingerprint"),"").putBoolean(key(pkg,"pending"),false).putString(key(pkg,"status"),"Not signed in").apply();}
            activity.runOnUiThread(()->update(activity.getWindow().getDecorView()));
        }catch(Exception unavailable){activity.runOnUiThread(()->ErrorExplainer.show(activity,"Could not sign out","Check RetroArch folder access, then try again."));}});
    }
    public static void refresh(Activity activity){
        if(!REFRESHING.compareAndSet(false,true))return;
        RetroAchievementsView.invalidateProgress(activity);
        WORKER.execute(()->{try{
            String pkg=target(activity);if(pkg.isEmpty())return;Store store=new Store(activity,pkg);String source=synchronize(activity,pkg,store);
            String fingerprint=RetroAchievementsPolicy.fingerprint(source);boolean enabled=RetroAchievementsPolicy.enabled(source),account=RetroAchievementsPolicy.account(source);
            boolean valid=prefs(activity).getBoolean(key(pkg,"verified"),false)&&fingerprint.equals(prefs(activity).getString(key(pkg,"verified_fingerprint"),""));
            String label=!enabled?"Achievements switched off":!account?"Not signed in":"Account saved; launch a supported game to sign in";
            if(enabled&&account&&RetroAchievementsPolicy.token(source)){
                if(!valid||System.currentTimeMillis()-prefs(activity).getLong(key(pkg,"verified_at"),0)>10*60*1000){try{valid=verify(source);if(valid)prefs(activity).edit().putLong(key(pkg,"verified_at"),System.currentTimeMillis()).apply();}catch(IOException offline){valid=false;label="Account saved; could not verify online";}}
                if(valid)label="Signed in as "+RetroAchievementsPolicy.value(source,"cheevos_username");
                else if(!label.contains("online"))label="Sign in again";
            }
            prefs(activity).edit().putBoolean(key(pkg,"verified"),valid&&enabled).putString(key(pkg,"verified_fingerprint"),valid?fingerprint:"").putString(key(pkg,"status"),label).apply();
        }catch(Exception unavailable){String pkg=target(activity);prefs(activity).edit().putBoolean(key(pkg,"verified"),false).putString(key(pkg,"status"),"Link RetroArch's folder to check your account").apply();}
        finally{REFRESHING.set(false);activity.runOnUiThread(()->update(activity.getWindow().getDecorView()));}});
    }
    private static boolean verify(String config)throws IOException{
        return request(RetroAchievementsPolicy.value(config,"cheevos_username"),null,RetroAchievementsPolicy.value(config,"cheevos_token")).optBoolean("Success",false);
    }
    private static JSONObject request(String user,String password,String token)throws IOException{
        HttpURLConnection connection=(HttpURLConnection)new URL("https://retroachievements.org/dorequest.php").openConnection();
        try{connection.setConnectTimeout(6000);connection.setReadTimeout(8000);connection.setInstanceFollowRedirects(false);connection.setRequestMethod("POST");connection.setDoOutput(true);
            connection.setRequestProperty("Content-Type","application/x-www-form-urlencoded; charset=UTF-8");connection.setRequestProperty("User-Agent","PixelNavigator/0.5.3");
            String form="r=login2&u="+URLEncoder.encode(user,"UTF-8")+(token==null?"&p="+URLEncoder.encode(password,"UTF-8"):"&t="+URLEncoder.encode(token,"UTF-8"));
            byte[] body=form.getBytes("UTF-8");connection.setFixedLengthStreamingMode(body.length);try(OutputStream out=connection.getOutputStream()){out.write(body);}Arrays.fill(body,(byte)0);
            if(connection.getResponseCode()!=200)throw new IOException("RetroAchievements is unavailable. Try again later.");
            try(InputStream in=connection.getInputStream();ByteArrayOutputStream out=new ByteArrayOutputStream()){
                byte[] b=new byte[2048];int n;while((n=in.read(b))!=-1){if(out.size()+n>65536)throw new IOException("Invalid account response");out.write(b,0,n);}
                try{return new JSONObject(out.toString("UTF-8"));}catch(Exception invalid){throw new IOException("Invalid account response");}}
        }finally{connection.disconnect();}
    }
    static String accountConfig(Context context)throws IOException{
        String pkg=target(context);Store store=new Store(context,pkg);
        return Dq4RendererPolicy.text(store.read(store.main));
    }
    public static String prepare(Context context,String pkg,String path)throws IOException{
        if(path==null||context.getSharedPreferences("pixelnavigator_settings",0).getString("retroarch_managed_config_uri.v2."+pkg,"").isEmpty())return path;
        synchronized(RetroAchievementsLink.class){synchronize(context,pkg,new Store(context,pkg));}return path;
    }
    private static synchronized String synchronize(Context context,String pkg,Store store)throws IOException{
        android.content.SharedPreferences settings=prefs(context);String source=Dq4RendererPolicy.text(store.read(store.main));
        if(source.isEmpty())throw new IOException("Managed profile missing");
        String changed=null,changedHash=null;
        if(settings.getBoolean(key(pkg,"pending"),false))for(String name:store.names()){
            byte[] b=store.read(name);if(b==null)continue;String candidate=Dq4RendererPolicy.text(b),hash=RetroAchievementsPolicy.fingerprint(candidate);
            if(!hash.equals(settings.getString(key(pkg,"before."+name),hash))){
                if(changedHash!=null&&!hash.equals(changedHash))throw new IOException("Multiple account profiles changed");changed=candidate;changedHash=hash;
            }
        }
        if(changed!=null)source=changed;
        if(!settings.getBoolean(key(pkg,"initialized"),false)){
            if(!RetroAchievementsPolicy.account(source)){
                String found=null,hash=null;
                for(String name:store.names()){byte[] b=store.read(name);if(b==null)continue;String candidate=Dq4RendererPolicy.text(b);
                    if(RetroAchievementsPolicy.account(candidate)){String next=RetroAchievementsPolicy.fingerprint(candidate);if(hash!=null&&!hash.equals(next))throw new IOException("Multiple saved accounts");found=candidate;hash=next;}}
                if(found!=null)source=found;
            }
            source=RetroAchievementsPolicy.enable(source);
        }
        RetroAchievementsPolicy.synchronize(store,store.names(),source);
        android.content.SharedPreferences.Editor e=settings.edit().putBoolean(key(pkg,"initialized"),true);
        if(changed!=null)e.putBoolean(key(pkg,"pending"),false);e.apply();return source;
    }
    private static void update(View view){if(view instanceof Badge){view.invalidate();view.setContentDescription("RetroAchievements: "+status(view.getContext()));}
        if("retroachievements_counter".equals(view.getTag())&&view instanceof TextView)RetroAchievementsView.summary((Activity)view.getContext(),(TextView)view);
        if("retroachievements_sign_out".equals(view.getTag()))view.setVisibility(verified(view.getContext())||RetroAchievementsWeb.linked(view.getContext())?View.VISIBLE:View.GONE);
        if("retroachievements_action".equals(view.getTag())&&view instanceof TextView)((TextView)view).setText(verified(view.getContext())?"ACCOUNT":"SIGN IN");
        if("retroachievements_detail".equals(view.getTag())&&view instanceof TextView)((TextView)view).setText(status(view.getContext()));
        if(view instanceof ViewGroup)for(int i=0;i<((ViewGroup)view).getChildCount();i++)update(((ViewGroup)view).getChildAt(i));}
    private static int dp(Context c,int v){return Math.round(v*c.getResources().getDisplayMetrics().density);}
    private static final class Badge extends View{
        boolean compact;private static Bitmap artwork;private final Paint paint=new Paint(Paint.ANTI_ALIAS_FLAG|Paint.FILTER_BITMAP_FLAG);
        Badge(Activity a){super(a);if(artwork==null){BitmapFactory.Options o=new BitmapFactory.Options();o.inScaled=false;int id=getResources().getIdentifier("retroachievements_status","drawable",a.getPackageName());artwork=BitmapFactory.decodeResource(getResources(),id,o);}setContentDescription("RetroAchievements: "+status(a));}
        @Override protected void onDraw(Canvas canvas){super.onDraw(canvas);if(artwork==null)return;
            Rect crop=verified(getContext())?new Rect(30,175,826,815):new Rect(889,175,1674,815);
            float availableHeight=compact?Math.min(getHeight()-dp(getContext(),6),dp(getContext(),17)):getHeight()-dp(getContext(),6);
            float scale=Math.min((getWidth()-dp(getContext(),4))/(float)crop.width(),availableHeight/crop.height());
            float w=crop.width()*scale,h=crop.height()*scale;canvas.drawBitmap(artwork,crop,new RectF((getWidth()-w)/2,(getHeight()-h)/2,(getWidth()+w)/2,(getHeight()+h)/2),paint);}
    }
    static final class Store implements Dq4RendererPolicy.Store{
        final ContentResolver resolver;final Uri uri;final String main,parent,path;
        Store(Context c,String pkg)throws IOException{
            resolver=c.getContentResolver();String selected=c.getSharedPreferences("pixelnavigator_settings",0).getString("retroarch_managed_config_uri.v2."+pkg,"");
            if(selected.isEmpty())throw new IOException("RetroArch folder access missing");uri=Uri.parse(selected);
            RetroArchConfigAccess.validateFolder(uri,pkg);String id=DocumentsContract.getDocumentId(uri);int slash=id.lastIndexOf('/');if(slash<0)throw new IOException("Invalid managed profile");
            parent=id.substring(0,slash);main=id.substring(slash+1);Dq4RendererPolicy.safeName(main);if(!main.startsWith("pixelnavigator")||!main.endsWith(".cfg"))throw new IOException("Invalid managed profile");
            path=id.startsWith("primary:")?"/storage/emulated/0/"+id.substring(8):id;
        }
        List<String> names(){LinkedHashSet<String> result=new LinkedHashSet<>();result.add(main);Collections.addAll(result,OWNED);return new ArrayList<>(result);}
        private Uri file(String name)throws IOException{
            if(!names().contains(name))throw new IOException("Unowned account profile");if(main.equals(name))return uri;
            try(Cursor q=resolver.query(DocumentsContract.buildChildDocumentsUriUsingTree(uri,parent),new String[]{DocumentsContract.Document.COLUMN_DOCUMENT_ID,DocumentsContract.Document.COLUMN_DISPLAY_NAME},null,null,null)){
                if(q==null)throw new IOException("Profile folder unavailable");Uri found=null;while(q.moveToNext())if(name.equals(q.getString(1))){if(found!=null||!(parent+"/"+name).equals(q.getString(0)))throw new IOException("Invalid account profile");found=DocumentsContract.buildDocumentUriUsingTree(uri,q.getString(0));}return found;
            }catch(SecurityException missing){throw new IOException("RetroArch folder access missing");}
        }
        public byte[] read(String name)throws IOException{Uri f=file(name);if(f==null)return null;try(InputStream in=resolver.openInputStream(f);ByteArrayOutputStream out=new ByteArrayOutputStream()){
            if(in==null)throw new IOException("Profile unavailable");byte[] b=new byte[8192];int n;while((n=in.read(b))!=-1){if(out.size()+n>2*1024*1024)throw new IOException("Profile too large");out.write(b,0,n);}return out.toByteArray();}}
        public void write(String name,byte[] data)throws IOException{Uri f=file(name);if(f==null)throw new IOException("Account profile unavailable");try(OutputStream out=resolver.openOutputStream(f,"wt")){if(out==null)throw new IOException("Profile unavailable");out.write(data);}}
        public void remove(String name)throws IOException{throw new IOException("Account profiles cannot be deleted");}
    }
}
