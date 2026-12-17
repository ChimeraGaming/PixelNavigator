package com.chimeragaming.pixelnavigator.games.dawnofsouls;

/** Selects the native engine from its own state signature without parallel polls. */
final class DawnOfSoulsReader {
    private final DawnOfSoulsState first;
    private final DawnOfSouls2State second;
    private int part=1;
    private final DawnOfSoulsTitleState titles;
    private boolean titleMode,seenField;
    private int chosen;
    DawnOfSoulsTitleState.Selection title;
    volatile String status="Waiting for Final Fantasy";
    DawnOfSoulsReader(Object client)throws Exception{first=new DawnOfSoulsState(client);second=new DawnOfSouls2State(client);titles=new DawnOfSoulsTitleState(client);}
    boolean isTitleSelectionActive(){return titleMode;}
    void setFinalFantasy2DoorProbes(java.util.Map<Integer,int[]> probes){second.setDoorProbes(probes);}
    DawnOfSoulsState.Snapshot readNative(){
        title=null;
        if(titleMode){
            title=titles.readNative();status=titles.status;
            if(!"Not title selection".equals(status)){if(title!=null){chosen=title.id;seenField=false;}return null;}
            titleMode=false;
        }
        DawnOfSoulsState.Snapshot value;
        if(part==1){
            value=first.readNative();status=first.status;
            if(value==null&&"Final Fantasy II".equals(status)){part=2;value=second.readNative();status=second.status;}
        }else{
            value=second.readNative();status=second.status;
            if(value==null&&"Final Fantasy I".equals(status)){part=1;value=first.readNative();status=first.status;}
        }
        if(value==null&&"Title Select".equals(status)){
            titleMode=true;title=titles.readNative();status=titles.status;
            if(title!=null){chosen=title.id;seenField=false;}
            return null;
        }
        if(value!=null)seenField=true;
        else if(!seenField&&!"Different game".equals(status)&&!"Connection interrupted".equals(status)){
            title=new DawnOfSoulsTitleState.Selection(part==2?1:chosen);status="Title Select";
        }
        return value;
    }
}
