// CHECKPOINT: complete World.cpp TU in which every function, the static initializer and
// the .bss block match retail when built with -fno-data-sections (see WorldGetInstance.md).
// World.cpp: one source for the retail translation unit World.cpp (STT_FILE #2748), verified in
// got-tools per-TU mode (miami_tu_v1). It merges the former units world-constructors,
// world-get-game-object-by-name, world-add-from-descriptor and world-init.
//
// Adapted from OpenGangstar/gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/World.cpp. License retained in ../rendering/WCH-LICENSE.txt.
// The constructor, destructors, AddFromDescriptor and GetInstance (a function-local
// singleton) are reconstructed from Miami retail assembly. Partial Miami ABI view: vptr
// then four words; the destructor is the only virtual. The whole file builds with
// -fno-data-sections: GetInstance addresses its guard and instance from one .bss anchor.

class GameObject;

namespace glitch {
namespace core {
template <class T>
class vector3d {
public:
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}

    T X;
    T Y;
    T Z;
};
typedef vector3d<float> vector3df;
}

// A header constant of the glitch particle system: every including file gets its own
// copy, initialised at startup, and it leads this file's .bss block.
namespace ps {
static const core::vector3df vHalf(0.5f, 0.5f, 0.5f);
}
}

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
    World();
    virtual ~World();

    static World* GetInstance();
    // Return type follows the reference's provisional declaration.
    bool GetGameObjectByName(GameObject**, int&, const char*);
    void AddFromDescriptor(const WorldDescriptor& descriptor, bool spawnPoints);
    void Init(const WorldDescriptor& descriptor);

private:
    int unknown4;
    int loaded;    // +8
    int unknown12; // +12
    int flags;     // +16
};

World::World()
{
    loaded = 0;
    unknown12 = 0;
    flags = 0;
}

World::~World()
{
}

bool World::GetGameObjectByName(GameObject**, int&, const char*)
{
    return false;
}

void World::AddFromDescriptor(const WorldDescriptor& descriptor, bool spawnPoints)
{
    flags |= descriptor.flags;
    loaded = 1;
    if (!spawnPoints)
        GameObjectManager::s_gom->Load(descriptor.name);
    else
        GameObjectManager::s_gom->LoadSpawnPoints(descriptor.name);
}

void World::Init(const WorldDescriptor& descriptor)
{
    AddFromDescriptor(descriptor, false);
    flags = descriptor.flags;
}

World* World::GetInstance()
{
    static World world;
    return &world;
}
