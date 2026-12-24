// Inactive research source; see SpawnPointCreateAllSpawnInstances.md. Goes into
// src/game/world/SpawnPoint.cpp before SpawnPoint::spawn(int), with these declarations:
// - LevelObject: `virtual void slot40();` to `slot44();`, then `virtual void deactivate();` (+180);
// - GameObjectManager: `LevelObject* CreateGameObjectFromMetatype(int metatype);`
// - SpawnPoint: `static void CreateAllSpawnInstances();`
// - `extern LevelObject* s_spawnPool[256];` instead of `[]`. The bound matters.

static inline int SpawnMetatypeCount(int type)
{
    return s_metatypesCount[type];
}

// Counts the pooled instances each metatype needs (one per spawnable metatype, fixed counts
// for seven special ones), creates them, frees their names and deactivates them.
void SpawnPoint::CreateAllSpawnInstances()
{
    GameObjectManager* gom = GameObjectManager::s_gom;
    int counts[256];
    memset(counts, 0, sizeof(counts));
    int extras[7][2] = {{90, 3}, {60, 3}, {91, 3}, {61, 11}, {190, 3}, {191, 3}, {4, 4}};
    for (int type = 0; type < 256; type++) {
        for (int i = 0; i < SpawnMetatypeCount(type); i++)
            counts[s_spawnMetatypes[type][i]] = 1;
    }
    for (int i = 0; i < 7; i++)
        counts[extras[i][0]] = extras[i][1];
    int slot = 0;
    for (int metatype = 0; metatype < 256; ++metatype) {
        int count = counts[metatype];
        for (int i = 0; i < count; ++i) {
            s_spawnPool[slot] = gom->CreateGameObjectFromMetatype(metatype);
            s_spawnPool[slot]->flags |= 256;
            s_spawnPool[slot]->GetMetatype();
            LevelObject* object = s_spawnPool[slot];
            delete[] object->name;
            object->name = 0;
            s_spawnPool[slot]->deactivate();
            ++slot;
        }
    }
}
