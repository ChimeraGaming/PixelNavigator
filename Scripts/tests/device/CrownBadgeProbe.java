import java.lang.reflect.*;
import java.util.*;

/** Tests badge telemetry with private records, without an emulator client. */
public final class CrownBadgeProbe {
    static void set(Object target,String name,Object value)throws Exception {
        Field field=target.getClass().getDeclaredField(name);field.setAccessible(true);field.set(target,value);
    }
    public static void main(String[] args)throws Exception {
        Class<?> unsafe=Class.forName("sun.misc.Unsafe");Field singleton=unsafe.getDeclaredField("theUnsafe");singleton.setAccessible(true);
        Class<?> type=Class.forName("com.chimeragaming.pixelnavigator.games.pokemoncrown.CrownTrackingView");
        Object view=unsafe.getMethod("allocateInstance",Class.class).invoke(singleton.get(null),type);
        set(view,"unclaimedMapItems",Collections.emptyList());set(view,"party",Collections.emptyList());set(view,"status","Live");
        Class<?> flagsType=Class.forName("com.chimeragaming.pixelnavigator.games.pokemoncrown.CrownFlagSnapshot");
        int[] flags={0x820,0x821,0x822,0x823,0x824,0x825,0x826,0x827,0x969,0x96a};
        for(int selected=-1;selected<10;selected++) {
            byte[] standard=new byte[0x120],expanded=new byte[0x200];
            if(selected>=0){int flag=flags[selected],index=flag>=0x900?flag-0x900:flag;byte[] bytes=flag>=0x900?expanded:standard;bytes[index/8]|=1<<(index&7);}
            set(view,"flagSnapshot",flagsType.getConstructor(byte[].class,byte[].class).newInstance(standard,expanded));
            Object telemetry=type.getMethod("hudTelemetry").invoke(view);
            boolean[] actual=(boolean[])telemetry.getClass().getMethod("getBadges").invoke(telemetry);
            if(actual.length!=10)throw new AssertionError("Crown has ten native badge slots");
            for(int i=0;i<10;i++)if(actual[i]!=(i==selected))throw new AssertionError("Wrong flag at Crown slot "+i);
        }
        Class<?> registry=Class.forName("com.chimeragaming.pixelnavigator.GameRegistry");
        Object profile=registry.getMethod("find",String.class).invoke(registry.getField("INSTANCE").get(null),"pokemon_crown");
        if((Integer)profile.getClass().getMethod("getBadgeCount").invoke(profile)!=10)throw new AssertionError("Badge artwork cell count");
        System.out.println("Crown: all ten original badge flag IDs, empty state and registry cell count passed; no live RAM writes");
    }
}
