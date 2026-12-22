// Reconstructed from Miami retail assembly.

class WorldDescriptor {
public:
    int flags;  // +0
    char* name; // +4
};

class GameObjectManager {
public:
    void LoadSpawnPoints(const char* name);
    void Load(char* name);

    static GameObjectManager* s_gom;
};

class World {
public:
    void AddFromDescriptor(const WorldDescriptor& descriptor, bool spawnPoints);

private:
    void* vtable;
    int unknown4;
    int loaded; // +8
    int unknown12;
    int flags; // +16
};

void World::AddFromDescriptor(const WorldDescriptor& descriptor, bool spawnPoints)
{
    flags |= descriptor.flags;
    loaded = 1;
    if (!spawnPoints)
        GameObjectManager::s_gom->Load(descriptor.name);
    else
        GameObjectManager::s_gom->LoadSpawnPoints(descriptor.name);
}
