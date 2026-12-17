package com.chimeragaming.pixelnavigator.ui;

import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.Arrays;
import brut.androlib.smali.SmaliBuilder;
import com.android.tools.smali.dexlib2.Opcodes;
import com.android.tools.smali.dexlib2.writer.builder.DexBuilder;

public final class RomLookupPolicyTest {
    private static int checks;
    private static void check(boolean value,String text){checks++;if(!value)throw new AssertionError(text);}
    private static String method(String source,String name){int start=source.indexOf(name);check(start>=0,"Missing production lookup method");int end=source.indexOf(".end method",start);return source.substring(start,end);}
    public static void main(String[] args)throws Exception{
        Path repo=Paths.get(args[0]);String[] ids={"final_fantasy_iv_advance","final_fantasy_v_advance","final_fantasy_vi_advance","final_fantasy_i_ii_dawn_of_souls_mob22"};
        String[][] files={
            {"Final Fantasy IV Advance (USA) - Bit Improvement v1.0a.gba","Final Fantasy 4 Advance.gba","FFIV Advance.gba"},
            {"Final Fantasy V Advance (USA) - Ians Balance Hack v1.21 + Treasure Table Fix.gba","Final Fantasy V Advance (USA).gba","Final Fantasy 5 Advance.gba"},
            {"Final Fantasy VI Advance (Europe) - Sound Restoration v2.1.gba","Final Fantasy VI Advance (Europe) (En,Fr,De,Es,It).gba","Final Fantasy VI Advance (Europe) - Sound Restoration + Orchestra v2.1.gba","Final Fantasy 6 Advance # GBA.GBA","FFVI Advance.gba"},
            {"Final Fantasy I & II - Dawn of Souls (USA) - Mod of Balance 2.2 Enhanced.gba","Final Fantasy I and II Dawn of Souls.gba","Final Fantasy 1 & 2 - Dawn of Souls.gba","Dawn of Souls.gba"}
        };
        for(int expected=0;expected<ids.length;expected++)for(int actual=0;actual<files.length;actual++)for(String file:files[actual])check(RomLookupPolicy.allowsFolderMatch(file,ids[expected])==(expected==actual),"Cross-title lookup: "+ids[expected]+" / "+file);
        for(String file:new String[]{"Super Mario Advance.gba","Final Fantasy Advance.gba","My Personal Patch.gba","Final Fantasy VII Advance.gba","Final Fantasy IX Advance.gba"})for(String id:ids)check(!RomLookupPolicy.allowsFolderMatch(file,id),"An unrelated or ambiguous file must not satisfy a Final Fantasy profile");
        check(!RomLookupPolicy.allowsFolderMatch("Final Fantasy I.gba",ids[3])&&!RomLookupPolicy.allowsFolderMatch("Final Fantasy II.gba",ids[3]),"Individual first/second titles do not masquerade as the combined cartridge");
        String[] dragonIds={"dragon_warrior_i_ii","dragon_warrior_iii"};
        String[][] dragonFiles={{"Dragon Warrior I & II (USA) (SGB Enhanced).gbc","Dragon Warrior 1 and 2.gbc","Dragon Quest I II.gbc"},{"Dragon Warrior III (USA).gbc","Dragon Warrior 3.gbc","Dragon Quest III.gbc","DWIII.gbc"}};
        for(int expected=0;expected<dragonIds.length;expected++)for(int actual=0;actual<dragonFiles.length;actual++)for(String file:dragonFiles[actual])check(RomLookupPolicy.allowsFolderMatch(file,dragonIds[expected])==(expected==actual),"Dragon cartridge identity: "+dragonIds[expected]+" / "+file);
        for(String file:new String[]{"Dragon Warrior I.gbc","Dragon Warrior II.gbc","Dragon Warrior IV.gbc","Final Fantasy III.gbc","Dragon Warrior.gbc","Mystery Quest III.gbc"})for(String id:dragonIds)check(!RomLookupPolicy.allowsFolderMatch(file,id),"Unrelated Dragon cartridge rejected: "+file);
        check(RomLookupPolicy.allowsFolderMatch("Pokemon Emerald.gba","pokemon_emerald"),"Other game families retain their existing matcher");
        check(RomLookupPolicy.readableRegisteredPath(null)==null&&RomLookupPolicy.readableRegisteredPath("")==null&&RomLookupPolicy.readableRegisteredPath("content://already-validated-manual/selection")==null,"Registered physical-path fallback handles absent/URI paths safely");
        Path scratch=repo.resolve("build/ff6-advance/lookup-research/files");Files.createDirectories(scratch);
        for(String[] group:files){Path file=scratch.resolve(group[0]);Files.write(file,new byte[]{1});check(file.toString().equals(RomLookupPolicy.readableRegisteredPath(file.toString())),"Actual registered filename must win before any fuzzy candidate: "+file.getFileName());}
        check(RomLookupPolicy.readableRegisteredPath(scratch.resolve("not-installed.gba").toString())==null,"Missing default allows the guarded linked-folder fallback");
        check(RomLookupPolicy.readableRegisteredPath(scratch.toString())==null,"A directory is not a ROM file");
        Path store=repo.resolve("Android/smali_classes13/com/chimeragaming/pixelnavigator/library/GameRomStore.smali"),folder=repo.resolve("Android/smali_classes13/com/chimeragaming/pixelnavigator/library/SystemRomFolderStore.smali");
        String path=method(new String(Files.readAllBytes(store),StandardCharsets.UTF_8).replace("\r\n","\n"),".method public final path(");
        int selected=path.indexOf("RomVersions;->selectedPath"),manualReturn=path.indexOf("return-object v0",selected),registered=path.indexOf("RomLookupPolicy;->readableRegisteredPath"),fuzzy=path.indexOf("SystemRomFolderStore;->find");
        check(selected>=0&&manualReturn>selected&&registered>manualReturn&&fuzzy>registered,"Production preserves explicit readable selections before registered file, then guarded fuzzy fallback");
        check(path.contains("move-object v1, v0\n    const/4 v3, 0x0\n    goto/16 :cond_3")&&path.contains("bof3_increase_max_damage")&&path.contains("patchedBof3Path$app_debug"),"Default-path preference preserves existing Breath of Fire III postprocessing and initialized settings fallback");
        String score=method(new String(Files.readAllBytes(folder),StandardCharsets.UTF_8).replace("\r\n","\n"),".method private final matchScore(");
        check(score.indexOf("MissingRomPrompt;->rejectFolderMatch")<score.indexOf("RomLookupPolicy;->allowsFolderMatch")&&score.indexOf("RomLookupPolicy;->allowsFolderMatch")<score.indexOf("getRomPath()"),"Production rejects title mismatch before fuzzy scoring and preserves previous exclusions");
        SmaliBuilder assembler=new SmaliBuilder(35);check(assembler.buildFile(store.toFile(),new DexBuilder(new Opcodes(35))),"Modified production GameRomStore assembles");check(assembler.buildFile(folder.toFile(),new DexBuilder(new Opcodes(35))),"Modified production SystemRomFolderStore assembles");
        System.out.println("PASS "+checks+" ROM lookup checks: supplied Final Fantasy names, cross-title rejection, explicit-selection/default precedence, preserved postprocessing and both production smali assemblies.");
    }
}
