// Reconstructed from Miami retail assembly.
// Counts down the respawn delay (unless respawning is forced), then tries the
// visible spawn points in order. A full zone (other than type 17) is skipped,
// and without a free slot only points whose occupant has type 204 or 205
// are retried. Spawns at the first point that allows it and resets the delay
// from the zone's metatype spawn constants.

template <class T> class GameAllocator {};

namespace std {
template <class T, class A> class vector {
public:
    unsigned int size() const { return finish - start; }
    T& operator[](unsigned int index) { return start[index]; }

private:
    T* start;
    T* finish;
    T* endOfStorage;
};
} // namespace std

bool IsForceRespawn();
void PrintSpawnInfo();
extern bool g_printSpawnInfo;

struct SpawnConstants {
    int unknown0;
    int unknown4;
    int minTime; // +8
    int maxTime; // +12
};

extern SpawnConstants* s_metatypesSpawnCst[];

class SpawnOccupantBase {};

class SpawnOccupantInfo {
public:
    char unknown0[44];
    unsigned char spawnType; // +44
};

class SpawnOccupant : public SpawnOccupantBase, public SpawnOccupantInfo {};

struct SpawnPointInfo {
    char unknown0[36];
    SpawnOccupant* occupant; // +36
};

class SpawnPoint {
public:
    void resetSpawnTime(int minTime, int maxTime);

    void* vtable;
    char unknown4[32];
    short spawnDelay; // +36
    int zoneType;     // +40
    unsigned char metatype; // +44
};

class SpawnZone : public SpawnPoint {
public:
    void Update(int elapsed);
    bool HasFreeSlot() const;
    void GetVisiblePoints();
    bool canSpawn(const SpawnPointInfo& info) const;
    void spawn(const SpawnPointInfo& info);

private:
    char unknown48[28];
    std::vector<SpawnPointInfo*, GameAllocator<SpawnPointInfo*> > visiblePoints; // +76
};

void SpawnZone::Update(int elapsed)
{
    if (IsForceRespawn()) {
        spawnDelay = 0;
    } else if (spawnDelay > 0) {
        spawnDelay -= elapsed;
        return;
    }
    bool hasFreeSlot = HasFreeSlot();
    if (!hasFreeSlot && zoneType != 17)
        return;
    GetVisiblePoints();
    for (unsigned int i = 0; i < visiblePoints.size(); i++) {
        SpawnPointInfo* info = visiblePoints[i];
        if (!hasFreeSlot) {
            SpawnOccupantInfo* occupant = info->occupant;
            unsigned char spawnType = occupant->spawnType;
            if (spawnType != 204) {
                if (spawnType != 205)
                    continue;
            }
        }
        if (canSpawn(*info)) {
            spawn(*info);
            if (g_printSpawnInfo)
                PrintSpawnInfo();
            SpawnConstants* constants = s_metatypesSpawnCst[metatype];
            resetSpawnTime(constants->minTime, constants->maxTime);
            return;
        }
    }
}
