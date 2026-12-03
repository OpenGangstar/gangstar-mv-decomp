// Adapted from WCH TrailMgr.cpp at 69988911f45f44aa0abe5305ed57be7161e1d984.
// WCH MIT notice retained at src/game/world/WCH-LICENSE.txt.

class Trail;

class TrailMgr {
public:
    bool AllocTrailList(Trail** list, int count);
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

bool TrailMgr::AllocTrailList(Trail** list, int count)
{
    TrailAllocationPool& pool = *reinterpret_cast<TrailAllocationPool*>(this);
    int found = 0;
    for (int slot = 0; slot < pool.trailCount; ++slot) {
        TrailAllocationSlot& trail = pool.trails[slot];
        if (!pool.allocated[slot] && trail.points->remainingLife <= 0) {
            list[found] = reinterpret_cast<Trail*>(&trail);
            pool.allocated[slot] = true;
            ++found;
        }
    }
    if (found == count)
        return true;

    const int trailCount = pool.trailCount;
    int matched = 0;
    for (int slot = 0; slot < trailCount && matched < count && list[matched]; ++slot) {
        if (list[matched] == reinterpret_cast<Trail*>(&pool.trails[slot])) {
            pool.allocated[slot] = false;
            ++matched;
        }
    }
    return false;
}
