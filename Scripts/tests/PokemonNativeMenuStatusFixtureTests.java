package com.chimeragaming.pixelnavigator.ui;

/** A validated Unbound menu may report transport readiness without changing tracker state. */
public final class PokemonNativeMenuStatusFixtureTests {
    private static final String WARNING="Start Unbound in RetroArch and enable Network Commands";
    private static int checks;
    private static void check(String expected,String game,String mode,boolean visible,boolean ready,long frame,long now,String raw){
        String actual=PokemonGamePages.nativeMenuStatus(game,mode,visible,ready,frame,now,raw);checks++;
        if(expected==null?actual!=null:!expected.equals(actual))throw new AssertionError("Unexpected menu status: "+actual);
    }
    public static void main(String[] args){
        check("Connected","pokemon_unbound","Bag",true,true,1000,1000,WARNING);
        check("Connected","pokemon_unbound","Party",true,true,1000,1800,WARNING);
        check(WARNING,"pokemon_unbound","Party",true,true,1000,1801,WARNING);
        check(WARNING,"pokemon_unbound","Bag",true,true,1000,999,WARNING);
        check(WARNING,"pokemon_unbound","Bag",true,false,1000,1100,WARNING);
        check(WARNING,"pokemon_unbound","Party",false,true,1000,1100,WARNING);
        check(WARNING,"pokemon_unbound","Map",true,true,1000,1100,WARNING);
        check(WARNING,"pokemon_unbound","Dex",true,true,1000,1100,WARNING);
        check(WARNING,"pokemon_unbound","Settings",true,true,1000,1100,WARNING);
        check(WARNING,"pokemon_clover","Bag",true,true,1000,1100,WARNING);
        check("Connected","pokemon_odyssey","Party",true,true,1000,1100,"Waiting for Odyssey gameplay…");
        check("Waiting for Odyssey gameplay…","pokemon_odyssey","Party",true,false,1000,1100,"Waiting for Odyssey gameplay…");
        for(String status:new String[]{"Battle","Transition","Live","Game menu","Waiting for game","Disconnected",null})
            check(status,"pokemon_unbound","Party",true,true,1000,1100,status);
        System.out.println("Passed "+checks+" native menu status guards");
    }
}
