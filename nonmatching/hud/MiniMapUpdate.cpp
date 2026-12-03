// Adapted from WCH MiniMap.cpp at 69988911f45f44aa0abe5305ed57be7161e1d984.
// WCH MIT notice retained at src/game/world/WCH-LICENSE.txt.

class AnimObject {
public:
    void UpdateFrame(float elapsed);
};

class LevelObject;

class MiniMap {
public:
    void update(double elapsed);
};

namespace {

struct LevelObjectSpeedTable {
    unsigned int precedingSlots[35];
    float (*getSpeed)(const LevelObject*);
};

struct LevelObjectSpeedView {
    const LevelObjectSpeedTable* vtable;
};

struct TrackingLink {
    TrackingLink* next;
    TrackingLink* previous;
};

struct TrackingNode {
    TrackingLink link;
    LevelObject* object;
    AnimObject* marker;
    bool animated;
};

struct MiniMapUpdateStorage {
    unsigned char unobservedPrefix[12];
    unsigned int flags;
    unsigned char unobservedBeforeTracking[76];
    TrackingLink trackedObjects;
    LevelObject* followedObject;
    unsigned char unobservedBeforeScale[4];
    float scale;
    unsigned char unobservedBeforeLimits[16];
    float minimumSpeed;
    float maximumSpeed;
    float minimumScale;
    float maximumScale;
};

typedef char CheckMiniMapUpdateLayout[
    sizeof(TrackingLink) == 8 && sizeof(TrackingNode) == 20
    && __builtin_offsetof(LevelObjectSpeedTable, getSpeed) == 140
    && __builtin_offsetof(TrackingNode, link) == 0
    && __builtin_offsetof(TrackingNode, object) == 8
    && __builtin_offsetof(TrackingNode, marker) == 12
    && __builtin_offsetof(TrackingNode, animated) == 16
    && __builtin_offsetof(MiniMapUpdateStorage, flags) == 12
    && __builtin_offsetof(MiniMapUpdateStorage, trackedObjects) == 92
    && __builtin_offsetof(MiniMapUpdateStorage, followedObject) == 100
    && __builtin_offsetof(MiniMapUpdateStorage, scale) == 108
    && __builtin_offsetof(MiniMapUpdateStorage, minimumSpeed) == 128
    && __builtin_offsetof(MiniMapUpdateStorage, maximumSpeed) == 132
    && __builtin_offsetof(MiniMapUpdateStorage, minimumScale) == 136
    && __builtin_offsetof(MiniMapUpdateStorage, maximumScale) == 140 ? 1 : -1];

} // namespace

void MiniMap::update(double elapsed)
{
    MiniMapUpdateStorage& map = *reinterpret_cast<MiniMapUpdateStorage*>(this);
    const LevelObject* followed = map.followedObject;
    if (!followed || !(map.flags & 1))
        return;

    const LevelObjectSpeedView& speedView = *reinterpret_cast<const LevelObjectSpeedView*>(followed);
    const float speed = speedView.vtable->getSpeed(followed);
    const float minimumSpeed = map.minimumSpeed;
    if (speed <= minimumSpeed) {
        map.scale = map.minimumScale;
    } else {
        const float maximumSpeed = map.maximumSpeed;
        if (speed < maximumSpeed) {
            const float minimumScale = map.minimumScale;
            float updatedScale = minimumScale;
            updatedScale += (map.maximumScale - minimumScale)
                * ((speed - minimumSpeed) / (maximumSpeed - minimumSpeed));
            map.scale = updatedScale;
        } else {
            map.scale = map.maximumScale;
        }
    }

    TrackingLink* const end = &map.trackedObjects;
    TrackingLink* link = end->next;
    while (link != end) {
        TrackingNode* node = reinterpret_cast<TrackingNode*>(link);
        if (!node->animated) {
            link = link->next;
            continue;
        }
        node->marker->UpdateFrame(static_cast<float>(elapsed));
        link = link->next;
    }
}
