// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/vehicles/Vehicle.cpp:356-361, 1063-1071, 1316-1339.
// See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI views only. Dispatch slots are modelled as explicit method
// tables; names follow WCH where the operation matches.

namespace glitch {
namespace core {
template<class T> struct vector3d {
    vector3d() : X(0), Y(0), Z(0) {}
    T X, Y, Z;
};

class quaternion {
public:
    void toEulerDegree(vector3d<float>& euler) const;
};
}

namespace scene {
struct ITimelineController;
struct ISceneNodeAnimator;

struct TimelineDispatch {
    unsigned int unknown0[3];
    void (*jumpTo)(ITimelineController*, int);               // +12
    unsigned int unknown16[10];
    int (*getCurrentClipIndex)(ITimelineController*);         // +56
    unsigned int unknown60;
    void (*setLoop)(ITimelineController*, bool);              // +64
};

struct ITimelineController {
    const TimelineDispatch* dispatch;
    unsigned int unknown4[3];
    int startTime;                                            // +16
};

struct AnimatorDispatch {
    unsigned int unknown0[14];
    int (*getAnimationClipIndex)(ISceneNodeAnimator*, const char*); // +56
    unsigned int unknown60[2];
    ITimelineController* (*getTimelineCtrl)(ISceneNodeAnimator*);   // +68
};

struct ISceneNodeAnimator {
    const AnimatorDispatch* dispatch;
};

// Miami keeps scene animators in a circular list whose header is the
// sentinel node. size() walks the list, as in STLport's std::list.
struct AnimatorList {
    struct Node {
        Node* next;
        Node* previous;
        ISceneNodeAnimator* animator;
    };

    Node* next;
    Node* previous;

    int size() const
    {
        const Node* first = next;
        const Node* last = reinterpret_cast<const Node*>(this);
        int count = 0;
        while (first != last) {
            first = first->next;
            ++count;
        }
        return count;
    }

    ISceneNodeAnimator* front() const { return next->animator; }
};

class ISceneNode {
public:
    const AnimatorList& getAnimators() const;
};
}
}

class LevelObject {
public:
    void SetRotation(const glitch::core::quaternion& rotation);
};

class Vehicle : public LevelObject {
public:
    void SetRotation(const glitch::core::quaternion& rotation);
    void startAnim(glitch::scene::ISceneNodeAnimator* animator, bool loop);
    bool isCurrentAnim(const char* name);
    glitch::scene::ITimelineController* getTimeline(glitch::scene::ISceneNode* node);
    bool isDoorAnim(const char* name, bool left) const;

private:
    unsigned char unobserved000[0x10];
    glitch::scene::ISceneNode* sceneNode;                     // +0x10
    unsigned char unobserved014[0x78 - 0x14];
    float rotationZ;                                          // +0x78
    float rotationX;                                          // +0x7c
    float rotationY;                                          // +0x80
    unsigned char unobserved084[0x28c - 0x84];
    glitch::scene::ISceneNodeAnimator* leftDoorAnimator;      // +0x28c
    glitch::scene::ISceneNodeAnimator* rightDoorAnimator;     // +0x290
    unsigned char unobserved294[0x3d0 - 0x294];
    int animationClipIndex;                                   // +0x3d0
};

void Vehicle::SetRotation(const glitch::core::quaternion& rotation)
{
    LevelObject::SetRotation(rotation);
    glitch::core::vector3d<float> angles;
    rotation.toEulerDegree(angles);
    rotationX = angles.X;
    rotationY = angles.Y;
    rotationZ = angles.Z;
}

bool Vehicle::isDoorAnim(const char* name, bool left) const
{
    glitch::scene::ISceneNodeAnimator* animator = left ? leftDoorAnimator : rightDoorAnimator;
    const int clip = animator->dispatch->getAnimationClipIndex(animator, name);
    glitch::scene::ITimelineController* timeline = animator->dispatch->getTimelineCtrl(animator);
    return clip == timeline->dispatch->getCurrentClipIndex(timeline);
}

void Vehicle::startAnim(glitch::scene::ISceneNodeAnimator* animator, bool loop)
{
    glitch::scene::ITimelineController* timeline = animator->dispatch->getTimelineCtrl(animator);
    if (timeline) {
        timeline->dispatch->setLoop(timeline, loop);
        timeline->dispatch->jumpTo(timeline, timeline->startTime);
    }
}

bool Vehicle::isCurrentAnim(const char* name)
{
    glitch::scene::ISceneNodeAnimator* animator = sceneNode->getAnimators().front();
    return animator->dispatch->getAnimationClipIndex(animator, name) == animationClipIndex;
}

// Miami drops the WCH diagnostic message for an empty list.
glitch::scene::ITimelineController* Vehicle::getTimeline(glitch::scene::ISceneNode* node)
{
    const glitch::scene::AnimatorList& animators = node->getAnimators();
    if (animators.size()) {
        glitch::scene::ISceneNodeAnimator* animator = animators.front();
        return animator->dispatch->getTimelineCtrl(animator);
    }
    return 0;
}
