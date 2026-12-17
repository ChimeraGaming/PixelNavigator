package com.chimeragaming.pixelnavigator.ui;

import com.chimeragaming.pixelnavigator.games.gba.Gen3PartyReader;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.List;

/** Crown Beta 1 v9's live party block. */
public final class CrownPartyReader {
    public static final class Record {
        public final int species, level, hp, held, gender;
        public final String name;
        public final boolean shiny;
        Record(int species, int level, int hp, int held, int gender, String name, boolean shiny) {
            this.species = species;
            this.level = level;
            this.hp = hp;
            this.held = held;
            this.gender = gender;
            this.name = name;
            this.shiny = shiny;
        }
    }

    public interface Memory {
        byte[] read(long address, int length) throws Exception;
    }

    private static final long PARTY = 0x0203b788L;
    private static final int RECORD_SIZE = 36;
    private static final int SLOTS = 9;

    private CrownPartyReader() {}

    public static List<Gen3PartyReader.PartyPokemon> read(Object client) {
        try {
            Method method = client.getClass().getMethod("read", long.class, int.class);
            return read((address, length) -> (byte[]) method.invoke(client, address, length));
        } catch (Exception ignored) {
            return null;
        }
    }

    public static List<Gen3PartyReader.PartyPokemon> read(Memory memory) throws Exception {
        List<Record> records = readRecords(memory);
        if (records == null) return null;
        List<Gen3PartyReader.PartyPokemon> party = new ArrayList<>(records.size());
        for (Record record : records) {
            Gen3PartyReader.PartyPokemon pokemon =
                    new Gen3PartyReader.PartyPokemon(record.species, record.shiny);
            pokemon.nickname = record.name;
            party.add(pokemon);
        }
        return party;
    }

    public static List<Record> readRecords(Memory memory) throws Exception {
        byte[] block = memory.read(PARTY, RECORD_SIZE * SLOTS);
        if (block == null || block.length != RECORD_SIZE * SLOTS) return null;
        List<Record> party = new ArrayList<>(SLOTS);

        // Crown stores nine fixed 36-byte slots. The byte formerly used as a
        // party count is inside the Bag and changes with inventory contents.
        for (int slot = 0; slot < SLOTS; slot++) {
            int at = slot * RECORD_SIZE;
            long personality = word(block, at);
            int species = half(block, at + 4) & 0x1ff;
            if (species == 0) continue;
            int hp = half(block, at + 6);
            int level = block[at + 14] & 255;
            if (personality == 0 || hp > 999 || level < 1 || level > 100) return null;
            String nickname = GbaPokemonText.text(block, at + 18, 10);
            if (nickname == null) return null;
            long trainer = word(block, at + 8);
            int shinyValue = (int) (personality ^ (personality >>> 16) ^
                    trainer ^ (trainer >>> 16)) & 0xffff;
            party.add(new Record(species, level, hp, half(block,at+12),
                    (personality & 1)==0?254:0, nickname, shinyValue < 8));
        }
        return party;
    }

    private static int half(byte[] bytes, int at) {
        return (bytes[at] & 255) | ((bytes[at + 1] & 255) << 8);
    }

    private static long word(byte[] bytes, int at) {
        return (half(bytes, at) & 0xffffL) | ((long) half(bytes, at + 2) << 16);
    }

}
