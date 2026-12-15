// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/vehicles/Vehicle.cpp:1341. See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI views only. Kept apart from getTimeline, which it calls.
// Miami drops the WCH diagnostic message for a missing timeline.

namespace glitch { namespace scene {
struct ITimelineController;

struct TimelineDispatch {
    unsigned int unknown0[3];
    void (*jumpTo)(ITimelineController*, int); // +12
};

struct ITimelineController {
    const TimelineDispatch* dispatch;
    unsigned int unknown4[3];
    int startTime;                             // +16
};

class ISceneNode;
} }

class Vehicle {
public:
    void playCurAnimFromStart();

private:
    glitch::scene::ITimelineController* getTimeline(glitch::scene::ISceneNode* node);

    unsigned char unobserved000[0x10];
    glitch::scene::ISceneNode* sceneNode; // +0x10
};

void Vehicle::playCurAnimFromStart()
{
    glitch::scene::ITimelineController* timeline = getTimeline(sceneNode);
    if (timeline)
        timeline->dispatch->jumpTo(timeline, timeline->startTime);
}
