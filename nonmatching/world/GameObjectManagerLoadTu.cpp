// Nonmatching candidate for GameObjectManager::Load (0x29f108). Compile it inside
// src/game/world/GameObjectManager.cpp after LoadSpawnPoints. LevelObject needs
// `bool hasFlag(unsigned int mask) const { return (flags & mask) == mask; }`.

extern int gNumGameObjects;

// Loads the level's objects; the spawn points are left to LoadSpawnPoints.
void GameObjectManager::Load(char* filename)
{
    ResStream buffer(filename, 1);
    DataStream stream(buffer, DataStream::LittleEndian);
    int count = stream.ReadInt();
    gNumGameObjects += count;
    int size;
    LevelObject* object;
    for (int i = 0; i < count; ++i) {
        size = stream.ReadInt();
        int end = stream.Tell() + size;
        int type = stream.Peek4();
        if (type == SpawnPointRecord || type == SpawnZoneRecord) {
            if (stream.Tell() != end)
                stream.Seek(end, 0);
        } else {
            object = LoadGameObject(stream);
            if (stream.Tell() != end)
                stream.Seek(end, 0);
            if (object) {
                if (object->hasFlag(1) || (object->flags & 2))
                    Add(object, object->getFrameActions());
                else
                    Add(object, 2);
            }
        }
    }
    ConnectTeleportNodes();
}
