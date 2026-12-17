package com.chimeragaming.pixelnavigator.games.dawnofsouls;

import java.util.List;

/** Native treasure state exposed to the shared atlas view. */
interface DawnOfSoulsItemSource {
    List<DawnOfSoulsItems.Item> items(DawnOfSoulsState.Snapshot state)throws Exception;
    boolean collected(DawnOfSoulsItems.Item item,DawnOfSoulsState.Snapshot state);
    DawnOfSoulsAtlas.Frame chest(DawnOfSoulsItems.Item item,DawnOfSoulsState.Snapshot state);
}
