// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/vehicles/Vehicle.cpp:1362. See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI views only. Dispatch names and return types follow WCH.

namespace glitch { namespace scene {
struct ITimelineController;
struct ISceneNodeAnimator;

struct TimelineDispatch {
    unsigned int unknown[18];
    void (*setScale)(ITimelineController*, float); // +72
};

struct ITimelineController {
    const TimelineDispatch* dispatch;
};

struct AnimatorDispatch {
    unsigned int unknown[12];
    void (*setAnimationClip)(ISceneNodeAnimator*, int); // +48
    unsigned int unknown52;
    int (*getAnimationClipIndex)(ISceneNodeAnimator*, const char*); // +56
    unsigned int unknown60[2];
    ITimelineController* (*getTimelineCtrl)(ISceneNodeAnimator*); // +68
};

struct ISceneNodeAnimator {
    const AnimatorDispatch* dispatch;
};

// Only the first entry and its value are observed here.
struct AnimatorEntry {
    unsigned int unknown[2];
    ISceneNodeAnimator* animator;
};

struct AnimatorList {
    const AnimatorEntry* first;
};

class ISceneNode {
public:
    const AnimatorList& getAnimators() const;
};
} }

class Vehicle {
public:
    void setAnim(const char* name, bool, float scale);

private:
    void setTransitionCallback(glitch::scene::ISceneNode* node);
    void playCurAnimFromStart();

    unsigned char unknown[0x10];
    glitch::scene::ISceneNode* sceneNode;
    unsigned char unknown14[0x3d0 - 0x14];
    int animationClipIndex;
};

void Vehicle::setAnim(const char* name, bool, float scale)
{
    glitch::scene::ISceneNodeAnimator* animator = sceneNode->getAnimators().first->animator;
    const int clip = animator->dispatch->getAnimationClipIndex(animator, name);
    if (clip != animationClipIndex) {
        glitch::scene::ITimelineController* timeline = animator->dispatch->getTimelineCtrl(animator);
        timeline->dispatch->setScale(timeline, scale);
        animator->dispatch->setAnimationClip(animator, clip);
        animationClipIndex = clip;
        setTransitionCallback(sceneNode);
        playCurAnimFromStart();
    }
}
