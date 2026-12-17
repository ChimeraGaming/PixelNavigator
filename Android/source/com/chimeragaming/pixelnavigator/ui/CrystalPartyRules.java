package com.chimeragaming.pixelnavigator.ui;

import java.util.ArrayList;
import java.util.List;
import org.json.JSONArray;

/** Original Party row status and cartridge submenu choices. */
public final class CrystalPartyRules {
    private CrystalPartyRules(){}
    static String status(PokemonRamReader.Mon mon){
        if(mon.hp==0)return "FNT";
        if((mon.status&8)!=0)return "PSN";
        if((mon.status&16)!=0)return "BRN";
        if((mon.status&32)!=0)return "FRZ";
        if((mon.status&64)!=0)return "PAR";
        if((mon.status&7)!=0)return "SLP";
        return "OK";
    }
    static String[] options(PokemonRamReader.Mon mon,JSONArray fieldMoves,JSONArray names){
        if(mon.egg)return new String[]{"STATS","SWITCH","CANCEL"};
        List<String> result=new ArrayList<>();
        if(!mon.linkMode&&fieldMoves!=null)for(int move:mon.moves)for(int i=0;i<fieldMoves.length();i++)if(move!=0&&move==fieldMoves.optInt(i)){result.add(names.optString(move-1,"?"));break;}
        result.add("STATS");result.add("SWITCH");result.add("MOVE");
        if(!mon.linkMode)result.add(mon.heldItem==0x9e||mon.heldItem>=0xb5&&mon.heldItem<=0xbd?"MAIL":"ITEM");
        if(result.size()<8)result.add("CANCEL");
        return result.toArray(new String[0]);
    }
}
