package com.chimeragaming.pixelnavigator.games.breathoffiregba;

import java.nio.file.*;
import java.util.*;
import java.util.zip.*;
import java.awt.image.BufferedImage;
import javax.imageio.ImageIO;

/** Compare cartridge reconstruction with the native GBA tilemaps in captured RAM. */
public final class Bof1GbaCapturedTests {
    private static int tests;
    private static void check(boolean valid,String label){if(!valid)throw new AssertionError(label);tests++;}
    public static final class Client {
        final byte[] header,ram,iram,palette,vram,io;
        public Client(Path folder)throws Exception {this(folder,0);}
        public Client(Path folder,int frame)throws Exception {
            String prefix=frame+"-";
            header=Files.readAllBytes(folder.resolve(prefix+"header.bin"));ram=Files.readAllBytes(folder.resolve(prefix+"ram.bin"));
            iram=Files.readAllBytes(folder.resolve(prefix+"iram.bin"));palette=Files.readAllBytes(folder.resolve(prefix+"pal.bin"));
            vram=Files.readAllBytes(folder.resolve(prefix+"vram.bin"));io=Files.readAllBytes(folder.resolve(prefix+"io.bin"));
        }
        public Map<Long,byte[]> readBatch(List<kotlin.Pair> ranges,long timeout){
            Map<Long,byte[]> result=new HashMap<>();
            for(kotlin.Pair pair:ranges){
                long address=((Number)pair.first).longValue();int length=((Number)pair.second).intValue();byte[] source;long base;
                if(address>=0x08000000L){source=header;base=0x080000a0L;}
                else if(address>=0x06000000L){source=vram;base=0x06000000L;}
                else if(address>=0x05000000L){source=palette;base=0x05000000L;}
                else if(address>=0x04000000L){source=io;base=0x04000000L;}
                else if(address>=0x03000000L){source=iram;base=0x03000000L;}
                else{source=ram;base=0x02000000L;}
                result.put(address,Arrays.copyOfRange(source,(int)(address-base),(int)(address-base)+length));
            }
            return result;
        }
    }
    private static int nativePixel(Client client,int x,int y){
        int[] colors=Bof1GbaMap.colors(client.palette);int result=colors[0];
        Integer[] order={0,1,2,3};Arrays.sort(order,Comparator.<Integer>comparingInt(bg->-(half(client.io,8+bg*2)&3)).thenComparingInt(bg->-bg));
        for(int bg:order){
            if((half(client.io,0)&(1<<(8+bg)))==0)continue;
            int control=half(client.io,8+bg*2),wide=(control&16384)!=0?512:256,high=(control&32768)!=0?512:256;
            int px=(x+half(client.io,16+bg*4))%wide,py=(y+half(client.io,18+bg*4))%high;
            int table=((control>>8)&31)*2048;
            int word=half(client.vram,table+(px/256+(py/256)*(wide/256))*2048+((py/8%32)*32+px/8%32)*2);
            int tx=px&7,ty=py&7;if((word&1024)!=0)tx=7-tx;if((word&2048)!=0)ty=7-ty;
            int at=((control>>2)&3)*16384+(word&1023)*32+ty*4+tx/2;
            int value=((client.vram[at]&255)>>((tx&1)*4))&15;if(value!=0)result=colors[((word>>12)&15)*16+value];
        }
        return result;
    }
    private static int half(byte[] values,int at){return Bof1GbaState.half(values,at);}
    private static void image(int[] pixels,int width,int height,Path path)throws Exception {
        BufferedImage image=new BufferedImage(width,height,BufferedImage.TYPE_INT_ARGB);image.setRGB(0,0,width,height,pixels,0,width);ImageIO.write(image,"png",path.toFile());
    }
    public static void main(String[] args)throws Exception {
        Path root=Paths.get(args[0]);Bof1GbaMap[] maps=new Bof1GbaMap[9];int[] counts=new int[9];byte[] templates;
        try(ZipFile zip=new ZipFile(root.resolve("Maps/GBA/breath_of_fire/breath_of_fire/usa/breath_of_fire_gba_maps_usa.zip").toFile())){
            for(int i=0;i<9;i++){
                byte[] data=read(zip,String.format("maps/bank_%02d.bin",i));maps[i]=new Bof1GbaMap(data);counts[i]=maps[i].layout.length;
                check(counts[i]>0&&maps[i].attributes.length>0,"bank "+i);
            }
            templates=read(zip,"sprites/templates.bin");
        }
        for(String folder:new String[]{"walk","town2","overworld","area013","area013-field","area013-rocks","world-state"}){
            Path source=root.resolve("build/issues/bof1/"+folder);Client client=new Client(source);Bof1GbaState reader=new Bof1GbaState(client);
            Bof1GbaState.Snapshot state=reader.read(counts);check(state!=null,"detect "+folder);
            Bof1GbaMap map=maps[state.bank];Bof1GbaMap.Bounds bounds=map.bounds(state);check(bounds.contains(state.x,state.y),"region contains player "+folder);
            Bof1GbaMap.Raster raster=map.render(state,bounds);int[] merged=raster.back.clone();for(int i=0;i<merged.length;i++)if(raster.front[i]!=0)merged[i]=raster.front[i];
            image(merged,raster.width,raster.height,source.resolve("reconstructed-map.png"));
            int[] oracle=new int[38400], comparison=new int[38400];
            int cameraX=half(state.globals,0xe2)+8,cameraY=half(state.globals,0xe6)+32,matches=0,total=0;
            System.out.println(folder+" bounds "+bounds.width+" x "+bounds.height);
            if(raster.width!=bounds.width){
                bounds=new Bof1GbaMap.Bounds(cameraX&~7,cameraY&~7,256,176);
                raster=map.render(state,bounds);merged=raster.back.clone();for(int i=0;i<merged.length;i++)if(raster.front[i]!=0)merged[i]=raster.front[i];
            }
            for(int y=0;y<160;y++)for(int x=0;x<240;x++){
                if(!bounds.contains(cameraX+x,cameraY+y))continue;
                int offset=(cameraY+y-bounds.y)*raster.width+cameraX+x-bounds.x;
                oracle[y*240+x]=nativePixel(client,x,y); comparison[y*240+x]=merged[offset];
                if(merged[offset]==oracle[y*240+x])matches++;total++;
            }
            System.out.println(folder+" native background matches "+matches+" / "+total);
            image(oracle,240,160,source.resolve("native-window.png"));image(comparison,240,160,source.resolve("reconstructed-window.png"));
            check(matches==total&&total>20000,"native background pixels "+folder);
            int actors=0;for(Bof1GbaState.Actor actor:state.actors){
                if(!bounds.contains(actor.x,actor.y))continue;
                Bof1GbaMap.Sprite sprite=Bof1GbaMap.sprite(state,actor,templates);check(sprite!=null,"native actor "+actors);
                check(Arrays.stream(sprite.pixels).anyMatch(pixel->pixel!=0),"actor visible "+actors);
                image(sprite.pixels,sprite.width,sprite.height,source.resolve("sprite-"+(actors++)+".png"));
            }
            check(actors>0,"player sprite "+folder);
            // Mutate a captured tile patch, then independently sample the native opened-chest words.
            int chestX=(cameraX+32)&~15,chestY=(cameraY+32)&~15;
            Bof1GbaMap.Treasure treasure=new Bof1GbaMap.Treasure(chestX,chestY,63,6,false,true);
            check(!state.treasureCollected(63,6),"unopened treasure flag");
            client.ram[0x2df8e+63]|=64;state=reader.read(counts);
            check(state.treasureCollected(63,6)&&!state.treasureCollected(63,5),"treasure flags use page and bit");
            int[] opened={0x72d2,0x76d2,0x72d3,0x76d3};
            Bof1GbaMap.Raster chest=map.render(state,new Bof1GbaMap.Bounds(chestX,chestY,16,16),map.animatedTiles(state),new Bof1GbaMap.Treasure[]{treasure},opened);
            int[] colors=Bof1GbaMap.colors(state.palette);
            for(int y=0;y<16;y++)for(int x=0;x<16;x++){
                int word=opened[(y/8)*2+x/8],tx=x&7,ty=y&7;
                if((word&1024)!=0)tx=7-tx;if((word&2048)!=0)ty=7-ty;
                int nibble=((state.tiles[(word&1023)*32+ty*4+tx/2]&255)>>((tx&1)*4))&15;
                if(nibble!=0&&chest.front[y*16+x]==0)check(chest.back[y*16+x]==colors[(word>>12)*16+nibble],"native opened tile palette and flip");
            }
            int flag=137;client.ram[0x2e03e+(flag>>3)]|=1<<(flag&7);state=reader.read(counts);
            check(state.collected(flag),"native pickup flag set");check(!state.collected(flag-1),"adjacent pickup flag clear");
            client.header[12]='X';check(reader.read(counts)==null,"wrong ROM rejected");client.header[12]='A';
            client.iram[0x4e90]=2;check(reader.read(counts)==null,"non-field mode rejected");client.iram[0x4e90]=0;
            client.io[0]=1;check(reader.read(counts)==null,"non-tiled display rejected");
        }
        Client title=new Client(root.resolve("build/issues/bof1/route-native"));
        Bof1GbaState.Snapshot beforeMove=new Bof1GbaState(new Client(root.resolve("build/issues/bof1/area013"))).read(counts);
        Bof1GbaState.Snapshot afterMove=new Bof1GbaState(new Client(root.resolve("build/issues/bof1/area013-field"))).read(counts);
        Bof1GbaMap.Raster beforeMap=maps[beforeMove.bank].render(beforeMove,maps[beforeMove.bank].bounds(beforeMove));
        Bof1GbaMap.Raster afterMap=maps[afterMove.bank].render(afterMove,maps[afterMove.bank].bounds(afterMove));
        check(beforeMove.x!=afterMove.x||beforeMove.y!=afterMove.y,"Area 013 fixtures cover different player positions");
        int changedStatic=0,changedAnimated=0;
        for(int i=0;i<beforeMap.back.length;i++)if(beforeMap.back[i]!=afterMap.back[i]||beforeMap.front[i]!=afterMap.front[i]){
            int x=beforeMap.bounds.x+i%beforeMap.width,y=beforeMap.bounds.y+i/beforeMap.width;
            int tile=maps[beforeMove.bank].tile(beforeMove,x,y)&1023;
            int word=maps[beforeMove.bank].tile(beforeMove,x,y),palette=(((word>>10)&7)+(beforeMove.globals[0x1e8c]&15))&15;
            if(tile>=992||!Arrays.equals(Arrays.copyOfRange(beforeMove.tiles,tile*32,(tile+1)*32),Arrays.copyOfRange(afterMove.tiles,tile*32,(tile+1)*32))
                    ||!Arrays.equals(Arrays.copyOfRange(beforeMove.palette,palette*32,(palette+1)*32),Arrays.copyOfRange(afterMove.palette,palette*32,(palette+1)*32)))changedAnimated++;else changedStatic++;
        }
        check(changedStatic==0&&changedAnimated>0,"Area 013 floor and walls stay stable while native torches animate");
        Client rockCapture=new Client(root.resolve("build/issues/bof1/area013-rocks"));
        Bof1GbaState.Snapshot rocks=new Bof1GbaState(rockCapture).read(counts);
        byte[] oam=Files.readAllBytes(root.resolve("build/issues/bof1/area013-rocks/0-oam.bin"));
        int testedRocks=0,rockCameraX=half(rocks.globals,0xe2)+8,rockCameraY=half(rocks.globals,0xe6)+32;
        for(Bof1GbaState.Actor rock:rocks.actors)if(!rock.player&&rock.palette==6&&Math.abs(rock.x-rocks.x)<=16&&Math.abs(rock.y-rocks.y)<=16){
            Bof1GbaMap.Sprite art=Bof1GbaMap.sprite(rocks,rock,templates);int[] oracle=new int[art.pixels.length],colors=Bof1GbaMap.colors(rockCapture.palette);
            for(int slot=127;slot>=0;slot--){
                int a0=half(oam,slot*8),a1=half(oam,slot*8+2),a2=half(oam,slot*8+4);
                if((a0&0x300)!=0||(a2>>12)!=6)continue;
                int x=(a1&511),y=a0&255;if(x>=256)x-=512;if(y>=160)y-=256;
                for(int py=0;py<8;py++)for(int px=0;px<8;px++){
                    int ox=x+px+rockCameraX-rock.x-art.x,oy=y+py+rockCameraY-rock.y-art.y;
                    if(ox<0||oy<0||ox>=art.width||oy>=art.height)continue;
                    int tx=(a1&4096)!=0?7-px:px,ty=(a1&8192)!=0?7-py:py;
                    int value=((rocks.sprites[(a2&1023)*32+ty*4+tx/2]&255)>>((tx&1)*4))&15;
                    if(value!=0)oracle[oy*art.width+ox]=colors[256+96+value];
                }
            }
            check(Arrays.equals(art.pixels,oracle),"Original movable rock pixels match independent native OAM decode");testedRocks++;
        }
        check(testedRocks==2,"Both rocks beside the player are tracked as scenery");
        check(new Bof1GbaState(title).read(counts)==null,"captured native title rejects stale map globals");
        Client battle=new Client(root.resolve("build/issues/bof1/live-battle"));
        check(new Bof1GbaState(battle).read(counts)==null,"captured active battle rejects retained field records");
        Bof1GbaState battleReader=new Bof1GbaState(battle);
        Bof1GbaState.Snapshot combat=battleReader.readScene(counts);
        check(combat!=null&&combat.battle,"native battle display detected");
        check(combat.enemies.size()==2,"two active Slimes without disabled effect record");
        for(Bof1GbaState.Enemy enemy:combat.enemies){
            check(enemy.id==21&&enemy.name.equals("Slime"),"native enemy identity");
            check(enemy.hp==12&&enemy.maxHp==12&&enemy.ap==0,"live enemy HP and AP");
            check(enemy.level==1&&enemy.power==2&&enemy.defense==12&&enemy.speed==1,"native battle stats");
        }
        Bof1GbaMap.Raster arena=Bof1GbaBattle.arena(combat);
        int[] merged=arena.back.clone();
        for(int y=0;y<160;y++)for(int x=0;x<240;x++){
            int control=half(battle.io,12),px=(x+half(battle.io,24))%((control&16384)!=0?512:256),py=(y+half(battle.io,26))%((control&32768)!=0?512:256);
            int word=half(battle.vram,((control>>8)&31)*2048+px/256*2048+((py/8)*32+px/8%32)*2);
            int tx=px&7,ty=py&7;if((word&1024)!=0)tx=7-tx;if((word&2048)!=0)ty=7-ty;
            int value=((battle.vram[((control>>2)&3)*16384+(word&1023)*32+ty*4+tx/2]&255)>>((tx&1)*4))&15;
            int pixel=Bof1GbaMap.colors(battle.palette)[value==0?0:(word>>12)*16+value];
            check(arena.back[y*240+x]==pixel,"native arena tile, palette, flip and scroll");
        }
        int battleActors=0;
        for(Bof1GbaState.Actor actor:combat.actors){
            Bof1GbaMap.Sprite sprite=Bof1GbaMap.sprite(combat,actor,templates);
            check(sprite!=null,"battle sprite pieces available");battleActors++;
            int sx=actor.x+sprite.x-arena.bounds.x,sy=actor.y+sprite.y-arena.bounds.y;
            for(int y=0;y<sprite.height;y++)for(int x=0;x<sprite.width;x++){
                int pixel=sprite.pixels[y*sprite.width+x];
                if(pixel!=0&&sx+x>=0&&sx+x<240&&sy+y>=0&&sy+y<160)merged[(sy+y)*240+sx+x]=pixel;
            }
        }
        check(battleActors==3,"one party actor and two enemy actors");
        image(merged,240,160,root.resolve("build/issues/bof1/live-battle/reconstructed-battle.png"));
        for(String folder:new String[]{"sign","battle-second"}){
            Bof1GbaState.Snapshot field=new Bof1GbaState(new Client(root.resolve("build/issues/bof1/"+folder))).readScene(counts);
            check(field!=null&&!field.battle&&field.enemies.isEmpty(),"escape ignores retained enemy records "+folder);
        }
        battle.io[0]|=(byte)128;
        check(battleReader.readScene(counts)==null&&battleReader.status.equals("Loading map"),"forced blank retains completed map");battle.io[0]&=127;
        battle.header[12]='X';check(battleReader.readScene(counts)==null&&battleReader.status.equals("Waiting for gameplay"),"wrong cartridge clears retained scene");
        check(new Bof1GbaState(title).readScene(counts)==null,"title is not BattleDex");
        Client menu=new Client(root.resolve("build/issues/bof1/menu-stats"));Bof1GbaState menuReader=new Bof1GbaState(menu);
        check(menuReader.readScene(counts)==null&&menuReader.status.equals("Game menu"),"native menu preserves last scene without rendering menu tiles as a map");
        menu.header[12]='X';check(menuReader.readScene(counts)==null&&menuReader.status.equals("Waiting for gameplay"),"wrong cartridge cannot preserve menu map");
        Client frog=new Client(root.resolve("build/issues/bof1/frog-stats"));
        Bof1GbaState.Snapshot frogBattle=new Bof1GbaState(frog).readScene(counts);
        check(frogBattle!=null&&frogBattle.battle&&frogBattle.enemies.size()==1,"captured Frog formation");
        Bof1GbaState.Enemy frogEnemy=frogBattle.enemies.get(0);
        check(frogEnemy.hp==11&&frogEnemy.maxHp==180&&frogEnemy.ap==12&&frogEnemy.maxAp==12,"damaged Frog uses current and maximum fields in native order");
        frog.iram[0x3420+0xfa]=3;frogBattle=new Bof1GbaState(frog).readScene(counts);
        check(frogBattle.enemies.get(0).ap==3&&frogBattle.enemies.get(0).maxAp==12,"spent AP does not reduce maximum AP");
        for(String formation:new String[]{"live-battle","held-battle"}){
            Client sample=new Client(root.resolve("build/issues/bof1/"+formation));Bof1GbaState.Snapshot active=new Bof1GbaState(sample).readScene(counts);
            Bof1GbaMap.Raster original=Bof1GbaBattle.arena(active);int[] drawn=new int[38400],oracle=new int[38400],colors=Bof1GbaMap.colors(sample.palette);
            for(Bof1GbaState.Actor actor:active.actors){
                Bof1GbaMap.Sprite art=Bof1GbaMap.sprite(active,actor,templates);int sx=actor.x+art.x-original.bounds.x,sy=actor.y+art.y-original.bounds.y;
                for(int py=0;py<art.height;py++)for(int px=0;px<art.width;px++)if(art.pixels[py*art.width+px]!=0&&sx+px>=0&&sx+px<240&&sy+py>=0&&sy+py<160)drawn[(sy+py)*240+sx+px]=art.pixels[py*art.width+px];
            }
            byte[] nativeOam=Files.readAllBytes(root.resolve("build/issues/bof1/"+formation+"/0-oam.bin"));
            for(int slot=127;slot>=0;slot--){
                int a0=half(nativeOam,slot*8),a1=half(nativeOam,slot*8+2),a2=half(nativeOam,slot*8+4);
                if((a0&0x300)!=0||a2==0x3ff||(a2>>12)>=8)continue;
                check((a0&0xc000)==0&&(a1>>14)<2,"captured native sprite pieces are square 8/16");
                int size=8<<(a1>>14),sx=a1&511,sy=a0&255;if(sx>=256)sx-=512;if(sy>=160)sy-=256;
                for(int py=0;py<size;py++)for(int px=0;px<size;px++){
                    if(sx+px<0||sx+px>=240||sy+py<0||sy+py>=160)continue;
                    int tx=(a1&4096)!=0?size-1-px:px,ty=(a1&8192)!=0?size-1-py:py;
                    int tile=(a2&1023)+tx/8+(ty/8)*32;
                    int value=((sample.vram[0x10000+tile*32+(ty&7)*4+(tx&7)/2]&255)>>((tx&1)*4))&15;
                    if(value!=0)oracle[(sy+py)*240+sx+px]=colors[256+(a2>>12)*16+value];
                }
            }
            check(Arrays.equals(drawn,oracle),"battle sprite pixels and placement match native OAM "+formation);
        }
        Client held=new Client(root.resolve("build/issues/bof1/held-battle"));
        Bof1GbaState.Snapshot heldState=new Bof1GbaState(held).readScene(counts);
        check(heldState!=null&&heldState.battle&&heldState.enemies.size()==1,"second active formation has one Slime");
        int level=heldState.globals[0x7b0+0xf2]&255;check(level==3,"party level is a byte");
        Bof1GbaState.Snapshot finalEscape=new Bof1GbaState(new Client(root.resolve("build/issues/bof1/final-field"),1)).readScene(counts);
        check(finalEscape!=null&&!finalEscape.battle&&finalEscape.map==0,"final installed build live escape restores world map");
        Client escaped=new Client(root.resolve("build/issues/bof1/sign"));
        check(new Bof1GbaState(escaped).read(counts)!=null,"captured field after escape returns immediately");
        // Frames 10 and 26 previously mapped one half of each sign onto its neighbor.
        // These static tiles must retain their own artwork throughout the walk.
        for(int frame=0;frame<36;frame++){
            Client walking=new Client(root.resolve("build/issues/bof1/sign-scroll"),frame);
            Bof1GbaState.Snapshot state=new Bof1GbaState(walking).read(counts);
            check(state!=null,"sign walk remains a field "+frame);
            int[] remap=maps[state.bank].animatedTiles(state);
            for(int tile=1000;tile<=1003;tile++)check(remap[tile-992]==tile,"static sign tile during camera movement "+frame+" / "+tile);
            int cameraX=half(state.globals,0xe2)+8,cameraY=half(state.globals,0xe6)+32;
            cameraX+=((half(state.io,24)-cameraX+128)&255)-128;
            cameraY+=((half(state.io,26)-cameraY+128)&255)-128;
            Bof1GbaMap.Bounds window=new Bof1GbaMap.Bounds(cameraX&~7,cameraY&~7,256,176);
            Bof1GbaMap.Raster raster=maps[state.bank].render(state,window);int mismatches=0;
            for(int y=0;y<160;y++)for(int x=0;x<240;x++){
                int at=(cameraY+y-window.y)*raster.width+cameraX+x-window.x;
                int pixel=raster.front[at]!=0?raster.front[at]:raster.back[at];
                if(pixel!=nativePixel(walking,x,y))mismatches++;
            }
            check(mismatches==0,"native displayed background throughout sign walk "+frame);
        }
        Client scripted=new Client(root.resolve("build/issues/bof1/world-state"));
        Bof1GbaState.Snapshot original=new Bof1GbaState(scripted).readScene(counts);
        Bof1GbaMap.Bounds structure=new Bof1GbaMap.Bounds(2944,2048,16,16);
        Bof1GbaMap.Raster intact=maps[0].render(original,structure);
        check(!maps[0].captureWorld(original),"unchanged world tile observations reuse cache");
        original.cameraX+=512;maps[0].captureWorld(original);
        check(Arrays.equals(intact.back,maps[0].render(original,structure).back),"world structure remains after camera moves away");
        scripted.ram[0x2e03e]^=1;Bof1GbaState.Snapshot changedStory=new Bof1GbaState(scripted).readScene(counts);changedStory.cameraX+=512;
        maps[0].captureWorld(changedStory);
        check(!Arrays.equals(intact.back,maps[0].render(changedStory,structure).back),"story change discards stale observed structures");
        scripted.ram[0x2e03e]^=1;
        Bof1GbaState.Snapshot restored=new Bof1GbaState(scripted).readScene(counts);
        check(Arrays.equals(intact.back,maps[0].render(restored,structure).back),"visible structure refreshes to current native state");
        System.out.println(tests+" captured-state checks passed");
    }
    private static byte[] read(ZipFile zip,String name)throws Exception {
        try(java.io.InputStream input=zip.getInputStream(zip.getEntry(name));java.io.ByteArrayOutputStream output=new java.io.ByteArrayOutputStream()){
            byte[] buffer=new byte[8192];for(int n;(n=input.read(buffer))!=-1;)output.write(buffer,0,n);return output.toByteArray();
        }
    }
}
