package com.chimeragaming.pixelnavigator.ui;

import android.app.Activity;
import android.content.res.ColorStateList;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.RippleDrawable;
import android.text.Editable;
import android.text.InputType;
import android.text.TextUtils;
import android.text.TextWatcher;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.inputmethod.EditorInfo;
import android.view.inputmethod.InputMethodManager;
import android.widget.AbsListView;
import android.widget.BaseAdapter;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ListView;
import android.widget.TextView;
import java.lang.reflect.Method;
import java.text.Normalizer;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Locale;
import java.util.WeakHashMap;

/** Searchable game rows used by the List and List Clean library themes. */
public final class GameListHome {
    private static final int WHITE=Color.rgb(238,245,253), MUTED=Color.rgb(151,173,195);
    private static final int BLUE=Color.rgb(47,186,239), LINE=Color.rgb(27,48,68);
    private static final WeakHashMap<Activity,Memory> MEMORY=new WeakHashMap<>();
    private static final class Memory {String query="";int first,top;}
    private GameListHome() {}
    private static int dp(Activity activity,int value){return Math.round(value*activity.getResources().getDisplayMetrics().density);}
    private static TextView label(Activity activity,String value,int size,int color){
        TextView text=new TextView(activity);text.setText(value);text.setTextSize(size);text.setTextColor(color);text.setGravity(Gravity.CENTER_VERTICAL);return text;
    }
    private static GradientDrawable box(Activity activity,int color){
        GradientDrawable shape=new GradientDrawable();shape.setColor(color);shape.setCornerRadius(dp(activity,8));shape.setStroke(dp(activity,1),LINE);return shape;
    }
    static String normalize(String value){return Normalizer.normalize(value,Normalizer.Form.NFD).replaceAll("\\p{M}+","").toLowerCase(Locale.ROOT).replaceAll("[^\\p{L}\\p{N}]+"," ").trim();}
    private static String systemAliases(String system){
        String id=normalize(system);
        if(id.equals("nes")||id.equals("famicom")||id.equals("nintendo entertainment system"))return "nes famicom fc";
        if(id.equals("gba")||id.equals("game boy advance"))return "gba";
        if(id.equals("gb")||id.equals("gbc")||id.equals("game boy")||id.equals("game boy color"))return "gb gbc";
        if(id.equals("ps1")||id.equals("psx")||id.equals("playstation"))return "ps1 psx psone";
        if(id.equals("ps2")||id.equals("playstation 2"))return "ps2";
        return "";
    }
    private static boolean systemAbbreviation(String word){return word.equals("nes")||word.equals("fc")||word.equals("gb")||word.equals("gbc")||word.equals("gba")||word.equals("ps1")||word.equals("psx")||word.equals("psone")||word.equals("ps2");}
    private static void action(Activity activity,GameFamiliesHome.Game game,boolean menu){
        try{
            Method method=activity.getClass().getDeclaredMethod("gameCard",game.profile.getClass(),int.class);method.setAccessible(true);
            View card=(View)method.invoke(activity,game.profile,3);
            if(menu)card.performLongClick();else card.performClick();
        }catch(Exception error){ErrorExplainer.show(activity,"Could not open this game",String.valueOf(error));}
    }
    private static final class Row {
        LinearLayout view;FrameLayout cover;TextView title,details,time,options;String boundId;
        Row(Activity activity,boolean compact){
            view=new LinearLayout(activity);view.setGravity(Gravity.CENTER_VERTICAL);view.setPadding(dp(activity,10),dp(activity,7),dp(activity,5),dp(activity,7));
            view.setLayoutParams(new AbsListView.LayoutParams(-1,dp(activity,compact?77:83)));
            view.setBackground(new RippleDrawable(ColorStateList.valueOf(Color.rgb(20,58,82)),box(activity,Color.rgb(5,17,30)),null));
            cover=new FrameLayout(activity);view.addView(cover,new LinearLayout.LayoutParams(dp(activity,compact?53:59),dp(activity,compact?59:65)));
            LinearLayout text=new LinearLayout(activity);text.setOrientation(LinearLayout.VERTICAL);text.setGravity(Gravity.CENTER_VERTICAL);text.setPadding(dp(activity,12),0,dp(activity,8),0);
            title=label(activity,"",compact?14:16,WHITE);title.setTypeface(Typeface.DEFAULT,Typeface.BOLD);title.setMaxLines(2);title.setEllipsize(TextUtils.TruncateAt.END);text.addView(title,new LinearLayout.LayoutParams(-1,-2));
            details=label(activity,"",compact?10:11,MUTED);details.setSingleLine(true);details.setEllipsize(TextUtils.TruncateAt.END);LinearLayout.LayoutParams meta=new LinearLayout.LayoutParams(-1,-2);meta.topMargin=dp(activity,4);text.addView(details,meta);
            view.addView(text,new LinearLayout.LayoutParams(0,-1,1));
            LinearLayout duration=new LinearLayout(activity);duration.setOrientation(LinearLayout.VERTICAL);duration.setGravity(Gravity.CENTER_VERTICAL|Gravity.RIGHT);
            TextView caption=label(activity,"PLAYTIME",compact?8:9,MUTED);caption.setGravity(Gravity.RIGHT);duration.addView(caption,new LinearLayout.LayoutParams(-1,-2));
            time=label(activity,"",compact?13:15,BLUE);time.setSingleLine(true);time.setGravity(Gravity.RIGHT);duration.addView(time,new LinearLayout.LayoutParams(-1,-2));view.addView(duration,new LinearLayout.LayoutParams(dp(activity,compact?75:88),-1));
            options=label(activity,"...",22,MUTED);options.setGravity(Gravity.CENTER);options.setFocusable(false);view.addView(options,new LinearLayout.LayoutParams(dp(activity,40),-1));
        }
        void bind(Activity activity,GameFamiliesHome.Game game){
            title.setText(LibraryOrder.cardName(game.name));details.setText(("COMING_SOON".equals(game.support)?"Coming soon":GameFamiliesHome.familyName(game.category))+" | "+TopPlaytimePage.systemName(game.system));time.setText(GamePlaytime.compactDuration(game.playtime));time.setContentDescription(GamePlaytime.readableDuration(game.playtime));
            if(!game.id.equals(boundId)){
                cover.removeAllViews();View art;
                try {Method method=activity.getClass().getDeclaredMethod("gameBoxArt",game.profile.getClass());method.setAccessible(true);art=(View)method.invoke(activity,game.profile);}
                catch(Exception unavailable){ImageView image=new ImageView(activity);image.setImageResource(game.cover);image.setScaleType(ImageView.ScaleType.FIT_CENTER);art=GameCoverView.wrap(activity,image,game.id,game.name);}
                cover.addView(art,new FrameLayout.LayoutParams(-1,-1));boundId=game.id;
            }
            options.setContentDescription("Options for "+game.name);options.setOnClickListener(view->action(activity,game,true));view.setContentDescription(game.name+", "+TopPlaytimePage.systemName(game.system));
        }
    }
    private static final class Games extends BaseAdapter {
        final Activity activity;final boolean compact;final List<GameFamiliesHome.Game> all,visible=new ArrayList<>();final List<String> keys=new ArrayList<>(),systems=new ArrayList<>(),titles=new ArrayList<>();
        Games(Activity activity,List<GameFamiliesHome.Game> games){
            this.activity=activity;compact=ThorScreen.bottomLayout(activity);all=new ArrayList<>(games);Collections.sort(all,(left,right)->LibraryOrder.compareGames(left.id,left.name,right.id,right.name));
            for(GameFamiliesHome.Game game:all){titles.add(" "+normalize(game.name)+" ");keys.add(normalize(game.name+" "+GameFamiliesHome.familyName(game.category)+" "+TopPlaytimePage.systemName(game.system)+" "+systemAliases(game.system)));systems.add(" "+systemAliases(game.system)+" ");}visible.addAll(all);
        }
        void filter(String query){
            String value=normalize(query);String[] words=value.isEmpty()?new String[0]:value.split(" +");visible.clear();
            for(int i=0;i<all.size();i++){boolean matches=true;for(String word:words)if(!(systemAbbreviation(word)?(systems.get(i).contains(" "+word+" ")||titles.get(i).contains(" "+word+" ")):keys.get(i).contains(word))){matches=false;break;}if(matches)visible.add(all.get(i));}notifyDataSetChanged();
        }
        @Override public int getCount(){return visible.size();}
        @Override public GameFamiliesHome.Game getItem(int position){return visible.get(position);}
        @Override public long getItemId(int position){return all.indexOf(getItem(position));}
        @Override public View getView(int position,View convert,ViewGroup parent){
            Row row;if(convert==null){row=new Row(activity,compact);row.view.setTag(row);}else row=(Row)convert.getTag();row.bind(activity,getItem(position));return row.view;
        }
    }
    public static View create(Activity activity,List<GameFamiliesHome.Game> games){
        Memory memory=MEMORY.get(activity);if(memory==null){memory=new Memory();MEMORY.put(activity,memory);}final Memory saved=memory;final int first=memory.first,offset=memory.top;final String initial=memory.query;
        LinearLayout root=new LinearLayout(activity);root.setOrientation(LinearLayout.VERTICAL);root.setTag("game_list_home");root.setPadding(dp(activity,5),0,dp(activity,5),0);root.setFocusableInTouchMode(true);
        LinearLayout searchRow=new LinearLayout(activity);searchRow.setGravity(Gravity.CENTER_VERTICAL);searchRow.setPadding(0,0,0,dp(activity,9));
        LinearLayout field=new LinearLayout(activity);field.setGravity(Gravity.CENTER_VERTICAL);field.setPadding(dp(activity,12),0,dp(activity,5),0);field.setBackground(box(activity,Color.rgb(6,21,36)));
        ImageView icon=new ImageView(activity);icon.setImageResource(android.R.drawable.ic_menu_search);icon.setColorFilter(MUTED);field.addView(icon,new LinearLayout.LayoutParams(dp(activity,19),dp(activity,19)));
        EditText search=new EditText(activity);search.setTag("game_list_search");search.setSingleLine(true);search.setTextSize(14);search.setTextColor(WHITE);search.setHintTextColor(MUTED);search.setHint(ThorScreen.bottomLayout(activity)?"Search games or systems":"Search games, families, or systems");search.setContentDescription("Search games");search.setBackgroundColor(Color.TRANSPARENT);search.setPadding(dp(activity,9),0,dp(activity,5),0);search.setInputType(InputType.TYPE_CLASS_TEXT|InputType.TYPE_TEXT_FLAG_NO_SUGGESTIONS);search.setImeOptions(EditorInfo.IME_ACTION_SEARCH|EditorInfo.IME_FLAG_NO_EXTRACT_UI|EditorInfo.IME_FLAG_NO_FULLSCREEN);field.addView(search,new LinearLayout.LayoutParams(0,-1,1));
        TextView clear=label(activity,"Clear",11,BLUE);clear.setGravity(Gravity.CENTER);clear.setContentDescription("Clear game search");field.addView(clear,new LinearLayout.LayoutParams(dp(activity,43),-1));searchRow.addView(field,new LinearLayout.LayoutParams(0,-1,1));
        TextView count=label(activity,"",11,MUTED);count.setGravity(Gravity.RIGHT|Gravity.CENTER_VERTICAL);count.setPadding(dp(activity,8),0,0,0);searchRow.addView(count,new LinearLayout.LayoutParams(dp(activity,77),-1));root.addView(searchRow,new LinearLayout.LayoutParams(-1,dp(activity,54)));
        FrameLayout area=new FrameLayout(activity);root.addView(area,new LinearLayout.LayoutParams(-1,0,1));ListView list=new ListView(activity);list.setTag("game_list_rows");list.setDivider(null);list.setDividerHeight(0);list.setClipToPadding(false);list.setPadding(0,0,dp(activity,3),0);list.setScrollBarStyle(View.SCROLLBARS_OUTSIDE_OVERLAY);list.setVerticalScrollBarEnabled(true);list.setCacheColorHint(Color.TRANSPARENT);area.addView(list,new FrameLayout.LayoutParams(-1,-1));
        TextView empty=label(activity,"No games found\nTry another title, family, or system.",15,MUTED);empty.setGravity(Gravity.CENTER);empty.setTag("game_list_empty");area.addView(empty,new FrameLayout.LayoutParams(-1,-1));list.setEmptyView(empty);
        Games adapter=new Games(activity,games);adapter.filter(initial);list.setAdapter(adapter);count.setText(adapter.getCount()+" results");search.setText(initial);clear.setVisibility(initial.isEmpty()?View.GONE:View.VISIBLE);
        list.setOnItemClickListener((parent,view,position,id)->action(activity,adapter.getItem(position),false));list.setOnItemLongClickListener((parent,view,position,id)->{action(activity,adapter.getItem(position),true);return true;});
        list.setOnScrollListener(new AbsListView.OnScrollListener(){public void onScrollStateChanged(AbsListView view,int state){}public void onScroll(AbsListView view,int position,int visible,int total){if(!view.isAttachedToWindow())return;saved.first=position;View firstChild=view.getChildAt(0);saved.top=firstChild==null?0:firstChild.getTop();}});
        search.addTextChangedListener(new TextWatcher(){public void beforeTextChanged(CharSequence value,int start,int count,int after){}public void onTextChanged(CharSequence value,int start,int before,int countChars){saved.query=value.toString();saved.first=0;saved.top=0;adapter.filter(saved.query);count.setText(adapter.getCount()+" results");clear.setVisibility(saved.query.isEmpty()?View.GONE:View.VISIBLE);list.setSelection(0);}public void afterTextChanged(Editable value){}});
        clear.setOnClickListener(view->search.setText(""));search.setOnEditorActionListener((view,action,event)->{if(action!=EditorInfo.IME_ACTION_SEARCH)return false;((InputMethodManager)activity.getSystemService(Activity.INPUT_METHOD_SERVICE)).hideSoftInputFromWindow(search.getWindowToken(),0);search.clearFocus();root.requestFocus();return true;});
        root.requestFocus();list.post(()->{if(saved.query.equals(initial))list.setSelectionFromTop(Math.min(first,Math.max(0,adapter.getCount()-1)),offset);});return root;
    }
    static boolean handleBack(Activity activity){View view=activity.getWindow().getDecorView().findViewWithTag("game_list_search");if(!(view instanceof EditText)||((EditText)view).getText().length()==0)return false;((EditText)view).setText("");view.clearFocus();return true;}
}
