package com.chimeragaming.pixelnavigator.games.dawnofsouls;

import java.nio.file.Files;
import java.nio.file.Path;

/** Replay fixtures come from a copied live state, advanced only in local mGBA. */
public final class DawnOfSoulsReplayTest {
    private static int checks;
    private static void check(boolean value,String message){checks++;if(!value)throw new AssertionError(message);}
    public static void main(String[] args)throws Exception{
        Path root=Path.of(args[0]),fixtures=root.resolve("build/ff1-offline-verified-transitions");
        byte[] rom=Files.readAllBytes(root.resolve("build/romhacking/ff1-2-dos-mob22/Final Fantasy I & II - Dawn of Souls (USA) - Mod of Balance 2.2 Enhanced.gba"));
        DawnOfSoulsState.Snapshot first=DawnOfSoulsState.decodeCaptured(rom,Files.readAllBytes(fixtures.resolve("00-none-ewram.bin")));
        DawnOfSoulsState.Snapshot moving=DawnOfSoulsState.decodeCaptured(rom,Files.readAllBytes(fixtures.resolve("01-right-ewram.bin")));
        DawnOfSoulsState.Snapshot town=DawnOfSoulsState.decodeCaptured(rom,Files.readAllBytes(fixtures.resolve("02-none-ewram.bin")));
        DawnOfSoulsState.Snapshot outside=DawnOfSoulsState.decodeCaptured(rom,Files.readAllBytes(fixtures.resolve("04-none-ewram.bin")));
        check(first!=null&&moving!=null&&town!=null&&outside!=null,"Stable local-core fixture rejected");
        check(first.mapId==0&&town.mapId==58&&outside.mapId==0,"Natural world/town/world sequence changed");
        check(first.width==4080&&first.height==4080&&town.width==784&&town.height==608,"World and town map dimensions merged");
        check(first.layoutAddress==outside.layoutAddress&&first.layoutAddress!=town.layoutAddress,"Native transition reused wrong terrain descriptor");
        check(first.playerX==2328&&first.playerY==2488&&town.playerX==392&&town.playerY==472,"Native entrance coordinates incorrect");
        check(moving.playerX==2343&&moving.playerX%16!=8,"Smooth per-pixel player movement snapped to tiles");
        check(first.player!=null&&town.player!=null&&first.player.spriteId==149&&town.player.spriteId==149,"Player sprite lost at map switch");
        check(town.actors.size()==8,"Story-hidden gate guards retained after the king introduction");
        check(town.actors.stream().noneMatch(a->a.slot>=8),"Removed story actors retained stale slots");
        check(DawnOfSoulsState.decodeCaptured(rom,Files.readAllBytes(fixtures.resolve("transition-27-ewram.bin")))==null,"World-to-town partial setup published");
        check(DawnOfSoulsState.decodeCaptured(rom,Files.readAllBytes(fixtures.resolve("transition-179-ewram.bin")))==null,"Town-to-world partial setup published");
        System.out.println("PASS: "+checks+" natural world/town replay checks");
    }
}
