// Reconstructed from Miami retail assembly.
// Nonmatching research candidate; see SpawnZoneGetClosestSpawnPoint.md.
// Finds the closest spawn point (in 2D) of the requested zone type. Points
// that have close neighbours are only accepted when they lie strictly
// within 10000 units (squared, truncated to an integer) of the reference
// object. Type 17 zones are additionally filtered by boat/helicopter kind.

void CustomFree(void* ptr, int flags);

namespace glitch {
namespace core {
template <class T> class vector3d {
public:
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d operator-(const vector3d& other) const { return vector3d(X - other.X, Y - other.Y, Z - other.Z); }
    T getLengthSQ() const { return X * X + Y * Y + Z * Z; }
    T X, Y, Z;
};
}
}
typedef glitch::core::vector3d<float> vector3df;

template <class T> class GameAllocator {};

namespace std {
template <class T, class A> class vector {
public:
    vector() : start(0), finish(0), endOfStorage(0) {}
    ~vector()
    {
        if (start)
            CustomFree(start, 0);
    }
    unsigned int size() const { return finish - start; }
    T& operator[](unsigned int i) { return start[i]; }

    T* start;
    T* finish;
    T* endOfStorage;
};
}

class LevelObject {
public:
    virtual void v0(); virtual void v1(); virtual void v2(); virtual void v3();
    virtual void v4(); virtual void v5(); virtual void v6(); virtual void v7();
    virtual void v8(); virtual void v9(); virtual void v10(); virtual void v11();
    virtual void v12(); virtual void v13(); virtual void v14(); virtual void v15();
    virtual void v16(); virtual void v17(); virtual void v18(); virtual void v19();
    virtual void v20(); virtual void v21(); virtual void v22();
    virtual vector3df GetPosition() const;      // +0x5c
};

class SpawnPoint {
public:
    bool hasCloseNeighbors(const LevelObject* object) const;
    vector3df getPosition() const { return vector3df(x, y, 0.0f); }

    int unknown0;
    float x;                    // +0x04
    float y;                    // +0x08
};

struct SpawnPointInfo {
    unsigned char unknown0[36];
    SpawnPoint* spawnPoint;     // +0x24
    unsigned char unknown28[4];
};

class GameObjectManager {
public:
    static bool isBoat(int metatype);
    static bool isHelicopter(int metatype);
};

class SpawnZone {
public:
    static void GetAllSpawnZones(std::vector<SpawnZone*, GameAllocator<SpawnZone*> >& zones);
    static SpawnPoint* GetClosestSpawnPoint(const vector3df& position, int type, const LevelObject* object,
        bool unused, bool wantBoat, bool wantHelicopter);
    int peekSpawnedMetatype(const SpawnPointInfo& info) const;

    unsigned char unknown0[40];
    int type;                   // +0x28
    unsigned char unknown2c[112 - 44];
    std::vector<SpawnPointInfo, GameAllocator<SpawnPointInfo> > points;  // +0x70
};

SpawnPoint* SpawnZone::GetClosestSpawnPoint(const vector3df& position, int type, const LevelObject* object,
    bool, bool wantBoat, bool wantHelicopter)
{
    std::vector<SpawnZone*, GameAllocator<SpawnZone*> > zones;
    GetAllSpawnZones(zones);

    const float positionX = position.X;
    const float positionY = position.Y;
    vector3df objectPosition = object->GetPosition();
    objectPosition.Z = 0.0f;

    SpawnPoint* best = 0;
    float bestDistance = 0.0f;
    const unsigned int zoneCount = zones.size();
    for (unsigned int i = 0; i < zoneCount; ++i) {
        SpawnZone* zone = zones[i];
        if (zone->type != type)
            continue;
        const unsigned int pointCount = zone->points.size();
        for (int j = 0; j < pointCount; ++j) {
            SpawnPoint* point = zone->points[j].spawnPoint;
            if (type == 17) {
                if (!wantBoat) {
                    if (GameObjectManager::isBoat(zones[i]->peekSpawnedMetatype(zone->points[j])))
                        continue;
                } else {
                    if (!GameObjectManager::isBoat(zones[i]->peekSpawnedMetatype(zone->points[j])))
                        continue;
                }
                if (!wantHelicopter) {
                    if (GameObjectManager::isHelicopter(zones[i]->peekSpawnedMetatype(zone->points[j])))
                        continue;
                } else {
                    if (!GameObjectManager::isHelicopter(zones[i]->peekSpawnedMetatype(zone->points[j])))
                        continue;
                }
            }
            const vector3df pointPosition = point->getPosition();
            const float distance = (vector3df(positionX, positionY, 0.0f) - pointPosition).getLengthSQ();
            const float objectDistance = (int)(pointPosition - objectPosition).getLengthSQ();
            if (best && !(distance < bestDistance))
                continue;
            if (point->hasCloseNeighbors(object)) {
                if (!(objectDistance < 10000.0f && objectDistance > 0.0f))
                    continue;
            }
            bestDistance = distance;
            best = point;
        }
    }
    best->hasCloseNeighbors(object);
    return best;
}
