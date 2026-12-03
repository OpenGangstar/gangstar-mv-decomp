// Adapted from WCH TrailMgr.cpp at 69988911f45f44aa0abe5305ed57be7161e1d984.
// WCH MIT notice retained at src/game/world/WCH-LICENSE.txt.

extern "C" void* memset(void* destination, int value, __SIZE_TYPE__ size);

class Trail {
public:
    bool Init(int pointCount, int mode, int lifetime, float width, float scale);
};

class TrailMgr {
public:
    bool Init(int count, int pointCount, int mode, int lifetime, float width, float scale);
};

namespace {

struct TrailStorage {
    unsigned char bytes[88];
};

struct TrailManagerInitStorage {
    unsigned char unobservedPrefix[4];
    TrailStorage trails[4];
    unsigned int allocationFlags;
    int trailCount;
    float trailScale;
    int trailMode;
};

typedef char CheckTrailManagerInitLayout[
    sizeof(TrailStorage) == 88 && sizeof(TrailManagerInitStorage) == 372
    && __builtin_offsetof(TrailManagerInitStorage, trails) == 4
    && __builtin_offsetof(TrailManagerInitStorage, allocationFlags) == 356
    && __builtin_offsetof(TrailManagerInitStorage, trailCount) == 360
    && __builtin_offsetof(TrailManagerInitStorage, trailScale) == 364
    && __builtin_offsetof(TrailManagerInitStorage, trailMode) == 368 ? 1 : -1];

} // namespace

bool TrailMgr::Init(int, int pointCount, int mode, int lifetime, float width, float scale)
{
    TrailManagerInitStorage& manager = *reinterpret_cast<TrailManagerInitStorage*>(this);
    manager.trailCount = 4;
    memset(&manager.allocationFlags, 0, sizeof(manager.allocationFlags));
    manager.trailMode = mode;
    manager.trailScale = scale;

    int slot = 0;
    while (reinterpret_cast<Trail*>(&manager.trails[slot])->Init(
        pointCount, mode, lifetime, width, scale)) {
        ++slot;
        if (slot >= manager.trailCount)
            return true;
    }

    return false;
}
