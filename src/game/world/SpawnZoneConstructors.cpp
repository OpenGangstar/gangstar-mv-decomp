// Reconstructed from Miami retail assembly.
// A spawn zone starts with a unit box around its origin, empty metatype,
// road-block and point lists and an empty name, and registers itself.
// GCC specialised the name's STLport block allocation into an IPA clone that
// takes only the string base; it is declared under its retail name.
// SpawnZone::slot1 is an undefined key function, so the vtable stays external.

void StringBaseAllocateBlock(void* base)
    __asm__("_ZN9stlp_priv12_String_baseIcSaIcEE17_M_allocate_blockEj.clone.5");

namespace glitch {
namespace core {
template <class T> class vector3d {
public:
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
};
} // namespace core
} // namespace glitch

class ZoneName {
public:
    ZoneName()
    {
        finish = data.buffer;
        storageEnd = (char*)&finish;
        StringBaseAllocateBlock(this);
        *finish = 0;
    }

private:
    union {
        char* heap;
        char buffer[16];
    } data;
    char* finish;     // +16
    char* storageEnd; // +20
};

template <class T> class ZoneVector {
public:
    ZoneVector() : start(0), finish(0), endOfStorage(0) {}

private:
    T* start;
    T* finish;
    T* endOfStorage;
};

struct RoadBlockInfo {
    int values[11];
};

class SpawnPoint {
public:
    SpawnPoint(bool isZone);
    virtual void slot0();

private:
    char unknown4[28];
};

class SpawnZone : public SpawnPoint {
public:
    SpawnZone();
    virtual void slot1();
    static void Add(SpawnZone* zone);

private:
    char unknown32[16];
    glitch::core::vector3d<float> boxMin; // +48
    glitch::core::vector3d<float> boxMax; // +60
    int unknown72;
    ZoneVector<int> metatypes;            // +76
    ZoneName name;                        // +88
    ZoneVector<RoadBlockInfo> roadBlocks; // +112
    ZoneVector<int> points;               // +124
};

SpawnZone::SpawnZone()
    : SpawnPoint(true), boxMin(-1.0f, -1.0f, -1.0f), boxMax(1.0f, 1.0f, 1.0f)
{
    Add(this);
}
