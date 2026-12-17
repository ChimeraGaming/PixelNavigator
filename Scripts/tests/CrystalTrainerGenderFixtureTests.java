package com.chimeragaming.pixelnavigator.ui;

import java.nio.file.Files;
import java.nio.file.Paths;
import java.security.MessageDigest;
import java.util.Arrays;

/** Compare the trainer marker with the verified original ROM routine. */
public final class CrystalTrainerGenderFixtureTests {
    private static int checks;
    private static void check(boolean value,String name){checks++;if(!value)throw new AssertionError(name);}
    private static byte[] hex(String value){byte[] bytes=new byte[value.length()/2];for(int i=0;i<bytes.length;i++)bytes[i]=(byte)Integer.parseInt(value.substring(i*2,i*2+2),16);return bytes;}
    private static String hex(byte[] bytes){StringBuilder value=new StringBuilder();for(byte b:bytes)value.append(String.format("%02x",b&255));return value.toString();}
    private static int originalMarker(byte[] routine,int caughtGender){
        int cursor=0,accumulator=0,address=0,marker=-1;boolean zero=false;
        for(int step=0;step<32;step++){
            int opcode=routine[cursor++]&255;
            switch(opcode){
                case 0xfa:cursor+=2;accumulator=caughtGender;break;
                case 0xa7:zero=accumulator==0;break;
                case 0x28:int distance=routine[cursor++];if(zero)cursor+=distance;break;
                case 0xfe:zero=accumulator==(routine[cursor++]&255);break;
                case 0xe6:accumulator&=routine[cursor++]&255;zero=accumulator==0;break;
                case 0x3e:accumulator=routine[cursor++]&255;break;
                case 0x21:address=(routine[cursor++]&255)|((routine[cursor++]&255)<<8);break;
                case 0x77:if(address!=0xc5ad)throw new AssertionError("Original trainer marker position changed");marker=accumulator;break;
                case 0xc9:return marker;
                default:throw new AssertionError("Unexpected original opcode "+opcode);
            }
        }
        throw new AssertionError("Original trainer marker did not return");
    }
    public static void main(String[] args)throws Exception{
        byte[] rom=Files.readAllBytes(Paths.get(args[0]));
        check(hex(MessageDigest.getInstance("MD5").digest(rom)).equals("967a0b5b33089515033fe4000c80362f"),"Exact original Crystal Awakening ROM");
        byte[] routine=Arrays.copyOfRange(rom,0x4df99,0x4df99+23);
        check(Arrays.equals(routine,hex("fa2cd1a72810fe7f280ce6803eef28023ef521adc577c9")),"Original trainer marker routine");
        byte[] ram=Files.readAllBytes(Paths.get(args[1]));
        check((ram[0xcff]&255)==1,"Captured native party caught gender/location");
        check((ram[0xe08]&255)==0x50,"Captured OT terminates after seven letters");
        check(CrystalNativeMenus.trainerGenderGlyph(ram[0xcff]&255)==0xef,"Captured native male marker");
        for(int value=0;value<256;value++)check(CrystalNativeMenus.trainerGenderGlyph(value)==originalMarker(routine,value),"Original marker behavior "+value);
        System.out.println("Passed "+checks+" exact native Crystal trainer-gender checks");
    }
}
