// Adapted from WCH TrailMgr.cpp at 69988911f45f44aa0abe5305ed57be7161e1d984.
// WCH MIT notice retained at src/game/world/WCH-LICENSE.txt.

class Trail;

class TrailMgr {
public:
    Trail* AllocTrail();
};

namespace {

struct TrailPointLifetime {
    unsigned char unobservedPrefix[24];
    int remainingLife;
};

struct TrailAllocationSlot {
    unsigned char unobservedPrefix[36];
    const TrailPointLifetime* points;
    unsigned char unobservedSuffix[48];
};

struct TrailAllocationPool {
    unsigned char unobservedPrefix[4];
    TrailAllocationSlot trails[4];
    unsigned char allocated[4];
    int trailCount;
};

typedef char CheckTrailAllocationLayout[
    sizeof(Trail*) == 4 && sizeof(TrailPointLifetime) == 28 && sizeof(TrailAllocationSlot) == 88
    && __builtin_offsetof(TrailPointLifetime, remainingLife) == 24
    && __builtin_offsetof(TrailAllocationSlot, points) == 36
    && __builtin_offsetof(TrailAllocationPool, trails) == 4
    && __builtin_offsetof(TrailAllocationPool, allocated) == 356
    && __builtin_offsetof(TrailAllocationPool, trailCount) == 360 ? 1 : -1];

} // namespace

Trail* TrailMgr::AllocTrail()
{
    TrailAllocationPool& pool = *reinterpret_cast<TrailAllocationPool*>(this);
    const int trailCount = pool.trailCount;
    for (int slot = 0; slot < trailCount; ++slot) {
        const TrailAllocationSlot& trail = pool.trails[slot];
        if (!pool.allocated[slot] && trail.points[0].remainingLife <= 0) {
            pool.allocated[slot] = 1;
            return reinterpret_cast<Trail*>(&pool.trails[slot]);
        }
    }
    return 0;
}
