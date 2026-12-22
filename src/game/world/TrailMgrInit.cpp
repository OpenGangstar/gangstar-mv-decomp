// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/world/TrailMgr.cpp TrailMgr::Init. See
// src/game/world/WCH-LICENSE.txt.
// Miami's TrailMgr holds four inline Trail objects (88 bytes each, from
// +4) instead of a heap array. The requested count is ignored: four
// trails are always initialized. The allocation flags are a fixed
// bool[4], cleared with an inlined memset (one word store). Member names
// follow WCH.

extern "C" void* memset(void* destination, int value, unsigned int count);

class Trail {
public:
    bool Init(int pointCount, int mode, int lifetime, float width, float scale);
    unsigned char storage[88];
};

class TrailMgr {
public:
    bool Init(int count, int pointCount, int mode, int lifetime, float width, float scale);

    int unknown0;
    Trail trails[4];     // +4
    bool allocated[4];   // +356
    int trailCount;      // +360
    float trailScale;    // +364
    int trailMode;       // +368
};

bool TrailMgr::Init(int, int pointCount, int mode, int lifetime, float width, float scale)
{
    trailCount = 4;
    memset(allocated, 0, sizeof(allocated));
    trailMode = mode;
    trailScale = scale;
    for (int i = 0; i < trailCount; ++i) {
        if (!trails[i].Init(pointCount, mode, lifetime, width, scale))
            return false;
    }
    return true;
}
