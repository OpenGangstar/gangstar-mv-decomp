// Reconstructed from Miami retail assembly.
// Restores the squared spawn distances in gSpawnInfos and turns every
// distance into its square root, post-loads every spawn zone in two passes
// and empties the spawn point list.

extern "C" float sqrtf(float value);

template <class T> class GameAllocator {};

namespace std {
template <class T, class A> class vector {
public:
    T* begin() { return start; }
    T* end() { return finish; }
    void clear()
    {
        if (start != finish)
            finish = start;
    }

private:
    T* start;
    T* finish;
    T* endOfStorage;
};
} // namespace std

struct SpawnInfo {
    float minDistance;
    float maxDistance;
    int unknown8;
    int unknown12;
};

extern SpawnInfo gSpawnInfos[7];

class SpawnPoint {
public:
    static std::vector<SpawnPoint*, GameAllocator<SpawnPoint*> > s_spawnPoints;
};

class SpawnZone;
extern std::vector<SpawnZone*, GameAllocator<SpawnZone*> > gSpawnZones;

class SpawnZone {
public:
    static void PostLoadAll();
    void PostLoad();
    void PostLoad2();
};

void SpawnZone::PostLoadAll()
{
    gSpawnInfos[0].minDistance = 4000000.0f;
    gSpawnInfos[0].maxDistance = 9000000.0f;
    gSpawnInfos[1].minDistance = 6250000.0f;
    gSpawnInfos[1].maxDistance = 32397042.0f;
    gSpawnInfos[2].minDistance = 6250000.0f;
    gSpawnInfos[2].maxDistance = 10240000.0f;
    gSpawnInfos[5].minDistance = 6250000.0f;
    gSpawnInfos[5].maxDistance = 32397042.0f;
    gSpawnInfos[6].minDistance = 6250000.0f;
    gSpawnInfos[6].maxDistance = 10240000.0f;
    gSpawnInfos[3].minDistance = 6250000.0f;
    gSpawnInfos[3].maxDistance = 32397042.0f;
    for (int i = 0; i < 7; i++) {
        gSpawnInfos[i].minDistance = sqrtf(gSpawnInfos[i].minDistance);
        gSpawnInfos[i].maxDistance = sqrtf(gSpawnInfos[i].maxDistance);
    }
    for (SpawnZone** it = gSpawnZones.begin(); it != gSpawnZones.end(); ++it)
        (*it)->PostLoad();
    for (SpawnZone** it = gSpawnZones.begin(); it != gSpawnZones.end(); ++it)
        (*it)->PostLoad2();
    SpawnPoint::s_spawnPoints.clear();
}
