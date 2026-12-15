// Nonmatching WCH-adaptation attempt for Checkpoint::Update (0x31dcac); see CheckpointUpdateWch.md.
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/missions/Checkpoint.cpp:90. See src/game/world/WCH-LICENSE.txt.
// Partial Miami ABI views only. Miami Load passes the CLightFactory
// instance, copies different record offsets and its enable() only forwards
// to LevelObject; isDead has no WCH counterpart and is reconstructed from
// the Miami retail assembly at 0x31dbbc.

namespace glitch {
namespace core {

template<class T> class vector3d {
public:
    T X, Y, Z;

    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}

    T getDistanceFromSQ(const vector3d& other) const
    {
        const vector3d delta(X - other.X, Y - other.Y, Z - other.Z);
        return delta.X * delta.X + delta.Y * delta.Y + delta.Z * delta.Z;
    }
};

} // namespace core

namespace collada { class CColladaFactory {}; }

namespace scene {
class ITimelineController;
class ISceneNodeAnimator;
class ISceneNode;

struct TimelineDispatch {
    void* unknown0[16];
    void (*setLoop)(ITimelineController*, bool); // +64
};

class ITimelineController {
public:
    const TimelineDispatch* dispatch;
};

struct AnimatorDispatch {
    void* unknown0[12];
    void (*setAnimationClip)(ISceneNodeAnimator*, int); // +48
    void* unknown52[4];
    ITimelineController* (*getTimelineCtrl)(ISceneNodeAnimator*); // +68
};

class ISceneNodeAnimator {
public:
    const AnimatorDispatch* dispatch;
};

// Intrusive list whose header is its own sentinel node.
struct AnimatorNode {
    AnimatorNode* next;
    AnimatorNode* prev;
    ISceneNodeAnimator* value; // +8
};

struct AnimatorList {
    AnimatorNode* next;
    AnimatorNode* prev;

    unsigned int getSize() const
    {
        unsigned int size = 0;
        for (const AnimatorNode* node = next;
             node != reinterpret_cast<const AnimatorNode*>(this); node = node->next)
            ++size;
        return size;
    }
};

struct SceneNodeDispatch {
    void* unknown0[40];
    const core::vector3d<float>& (*getPosition)(ISceneNode*); // +160
    void (*setPosition)(ISceneNode*, const core::vector3d<float>&); // +164
    void* unknown168[4];
    void (*updateAbsolutePosition)(ISceneNode*, bool); // +184
};

class ISceneNode {
public:
    const AnimatorList& getAnimators() const;

    const SceneNodeDispatch* dispatch;
};
} // namespace scene
} // namespace glitch

class CLightFactory : public glitch::collada::CColladaFactory {
public:
    static CLightFactory* getInstance();
};

class CameraManager {
public:
    static CameraManager* getInstance();

    glitch::scene::ISceneNode* camera; // +0
};

namespace Structs {
struct Marker {
    unsigned char unknown[0x48];
};

struct Checkpoint : Marker {
    int unknown72;
    int unknown76;
    int unknown80;
    bool unknown84;
};
}

class Checkpoint;

// Miami Checkpoint vtable slots used here.
struct CheckpointDispatch {
    void* unknown0[23];
    glitch::core::vector3d<float> (*GetPosition)(const Checkpoint*); // +92
    void* unknown96[28];
    void (*show)(Checkpoint*); // +208
    void (*hide)(Checkpoint*); // +212
};

class LevelObject {
public:
    void Update(int elapsed);
    void enable();

    const CheckpointDispatch* dispatch;
    unsigned short unknown4; // +4, bit 1: shown
    unsigned char unknown6[0x10 - 0x6];
    glitch::scene::ISceneNode* sceneNode; // +16
    unsigned char unknown20[0x2c - 0x14];
};

class Transformation : public LevelObject {
public:
    glitch::scene::ISceneNode* grabSceneNode(int id, void*** parameters);
    void SetPosition(const glitch::core::vector3d<float>& value);
    void Load(const Structs::Marker& data, glitch::collada::CColladaFactory* factory);

private:
    unsigned char unknown44[0x4c - 0x2c];
};

class Checkpoint : public Transformation {
public:
    bool isDead() const;
    void SetPosition(const glitch::core::vector3d<float>& position);
    void enable();
    void Update(int elapsed);
    void Load(const Structs::Checkpoint& data);
    glitch::scene::ISceneNode* grabSceneNode(int id, void*** parameters);

private:
    int unknown76;
    int unknown80;
    int radius; // +84
    bool unknown88;
};

bool Checkpoint::isDead() const
{
    return false;
}

void Checkpoint::SetPosition(const glitch::core::vector3d<float>& position)
{
    Transformation::SetPosition(position);
    glitch::scene::ISceneNode* node = sceneNode;
    if (node) {
        node->dispatch->setPosition(node, position);
        node->dispatch->updateAbsolutePosition(node, false);
    }
}

void Checkpoint::enable()
{
    LevelObject::enable();
}

void Checkpoint::Update(int elapsed)
{
    // The retail code calls GetPosition twice and uses only the second result.
    const glitch::core::vector3d<float> unusedPosition = dispatch->GetPosition(this);
    const glitch::core::vector3d<float> position = dispatch->GetPosition(this);
    glitch::scene::ISceneNode* camera = CameraManager::getInstance()->camera;
    const float distanceSquared = position.getDistanceFromSQ(camera->dispatch->getPosition(camera));
    const float visibilityDistanceSquared = 100000000.0f;
    const bool shown = (unknown4 & 2) != 0;
    if (!shown && distanceSquared <= visibilityDistanceSquared)
        dispatch->show(this);
    else if (shown && distanceSquared > visibilityDistanceSquared)
        dispatch->hide(this);
    LevelObject::Update(elapsed);
}

void Checkpoint::Load(const Structs::Checkpoint& data)
{
    Transformation::Load(data, CLightFactory::getInstance());
    unknown76 = data.unknown80;
    unknown80 = data.unknown76;
    radius = data.unknown72;
    unknown88 = data.unknown84;
}

glitch::scene::ISceneNode* Checkpoint::grabSceneNode(int id, void*** parameters)
{
    glitch::scene::ISceneNode* node = Transformation::grabSceneNode(id, parameters);
    const glitch::scene::AnimatorList& animators = node->getAnimators();
    if (animators.getSize() != 0) {
        glitch::scene::ISceneNodeAnimator* animator = animators.next->value;
        animator->dispatch->setAnimationClip(animator, 0);
        glitch::scene::ITimelineController* timeline = animator->dispatch->getTimelineCtrl(animator);
        timeline->dispatch->setLoop(timeline, true);
    }
    return node;
}
