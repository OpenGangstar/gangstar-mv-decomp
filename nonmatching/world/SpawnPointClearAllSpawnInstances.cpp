// Reconstructed from Miami retail assembly.
// Releases every pooled spawn object and metatype list, resets the spawn
// tables, deletes all spawn zones and spawn points and forgets the chased
// vehicle. Uncalled virtuals are placeholders.

extern "C" void* memset(void* destination, int value, unsigned int size);

template <class T> class GameAllocator {};

namespace std {
template <class T, class A> class vector {
public:
    unsigned int size() const { return finish - start; }
    T& operator[](unsigned int index) { return start[index]; }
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

class PooledObject {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void release(); // +16
};

class SpawnZone {
public:
    virtual ~SpawnZone();
};

class SpawnPoint {
public:
    virtual ~SpawnPoint();
    static void ClearAllSpawnInstances();
    static unsigned char s_spawnedCops;
};

struct SpawnConstants;
class Vehicle;

extern PooledObject* s_spawnPool[256];
extern int* s_spawnMetatypes[256];
extern unsigned char s_metatypesCount[256];
extern SpawnConstants* s_metatypesSpawnCst[256];
extern std::vector<SpawnZone*, GameAllocator<SpawnZone*> > gSpawnZones;
extern std::vector<SpawnPoint*, GameAllocator<SpawnPoint*> > gSpawnPoints;
extern Vehicle* gChasedVehicle;

void SpawnPoint::ClearAllSpawnInstances()
{
    for (int i = 0; i < 256; i++) {
        if (s_spawnPool[i]) {
            s_spawnPool[i]->release();
            s_spawnPool[i] = 0;
        }
    }
    for (int i = 0; i < 256; i++) {
        delete[] s_spawnMetatypes[i];
        s_spawnMetatypes[i] = 0;
    }
    memset(s_metatypesCount, 0, 256);
    memset(s_spawnMetatypes, 0, 256);
    memset(s_metatypesSpawnCst, 0, 1024);
    memset(s_spawnPool, 0, 1024);
    s_spawnedCops = 0;
    for (unsigned int i = 0; i < gSpawnZones.size(); i++)
        delete gSpawnZones[i];
    for (unsigned int i = 0; i < gSpawnPoints.size(); i++)
        delete gSpawnPoints[i];
    gSpawnZones.clear();
    gSpawnPoints.clear();
    gChasedVehicle = 0;
}
