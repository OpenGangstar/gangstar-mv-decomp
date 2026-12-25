// CharacterAnimator.cpp: one source for the retail translation unit CharacterAnimator.cpp
// (STT_FILE #13518, Game/Gangstar), verified in per-TU mode (miami_tu_v1). It merges the
// CharacterAnimator bodies of the former units CharacterAnimatorConstructor.cpp,
// AnimationTrivialCtors.cpp, AnimatorTinyAccessors.cpp, CharacterAnimatorQueries.cpp,
// CharacterMisc.cpp and CharacterAnimatorSubAnimation.cpp, and the unintegrated legacy-b
// units CharacterAnimatorSetMainAnimation.cpp and CharacterAnimatorSetAnimationClip.cpp, on
// one class view. Functions appear in retail address order.
// Not reconstructed here yet: updateAnimation.
//
// Reconstructed from Miami retail assembly (no West Coast Hustle counterpart for most
// bodies). Partial Miami ABI views only; field names are provisional.
//
// Layout: the animator embeds a Data::AnimationSet at offset 0 (its vtable is installed
// first; it has no virtual destructor, so ~CharacterAnimator is empty), the owning character
// at +0x2b8, the animation tree at +0x2d0 and its selector at +0x2d4, then five 32-byte
// animation clips from +0x2d8: +0x2f8 is the main clip and +0x318 the sub clip, which
// starts at animation -2. GCC 4.4 emits identical complete (C1) and base (C2) bodies.

namespace glitch {
namespace core {
template <typename T>
struct vector3d {
    vector3d() : X(0), Y(0), Z(0) {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d operator-(const vector3d& other) const
    {
        return vector3d(X - other.X, Y - other.Y, Z - other.Z);
    }
    vector3d& operator=(const vector3d& other)
    {
        X = other.X;
        Y = other.Y;
        Z = other.Z;
        return *this;
    }

    T X;
    T Y;
    T Z;
};
}
// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
namespace scene {
// Partial view: only the two position slots are established.
class ISceneNode {
public:
    virtual void v0(); virtual void v1(); virtual void v2(); virtual void v3();
    virtual void v4(); virtual void v5(); virtual void v6(); virtual void v7();
    virtual void v8(); virtual void v9(); virtual void v10(); virtual void v11();
    virtual void v12(); virtual void v13(); virtual void v14(); virtual void v15();
    virtual void v16(); virtual void v17(); virtual void v18(); virtual void v19();
    virtual void v20(); virtual void v21(); virtual void v22(); virtual void v23();
    virtual void v24(); virtual void v25(); virtual void v26(); virtual void v27();
    virtual void v28(); virtual void v29(); virtual void v30(); virtual void v31();
    virtual void v32(); virtual void v33(); virtual void v34(); virtual void v35();
    virtual void v36(); virtual void v37(); virtual void v38(); virtual void v39();
    virtual const core::vector3d<float>& getPosition() const;     // +0xa0
    virtual void setPosition(const core::vector3d<float>& value); // +0xa4
};
}
}
class IStreamBase;

namespace Data {
class AnimationSet {
public:
    virtual void finalize();
    virtual void read(IStreamBase* stream);

    unsigned char unknown4[0x2b8 - 4];
};
} // namespace Data

class Character {
public:
    int getAnimationDataBaseID();
    void updateSubAnimation();

    unsigned char unobserved0[0x2c];
    Data::AnimationSet animationSet;           // +0x2c
};

class AnimationManager {
public:
    struct Clip {
        Clip()
            : loop(false), started(false), finished(false), blendIn(0), anim(-1), blendOut(125),
              speed(1.0f), requestedAnim(-1), clipId(-1), flags(0) {}

        bool loop;              // +0
        bool started;           // +1
        bool finished;          // +2
        int blendIn;            // +4
        int anim;               // +8
        int blendOut;           // +12
        float speed;            // +16
        int requestedAnim;      // +20
        int clipId;             // +24
        int flags;              // +28
    };

    static AnimationManager* getInstance();
    int getAnimation(const Data::AnimationSet& set, int animation) const;
    static bool isFullAnimation(int anim);
    static bool isSubAnimation(int anim);
    static int getFilter(const Data::AnimationSet& set, const Clip& main, const Clip& sub);
};

// Animator-tree dispatch is observed through raw function tables.
struct ControlDispatch {
    void* unknown0[4];
    void (*apply)(void*, glitch::scene::ISceneNode*, int);     // +16
};
struct Control {
    const ControlDispatch* dispatch;
};
struct TreeNodeDispatch {
    void* unknown0[2];
    Control* (*getControl)(void*);                              // +8
};
struct TreeNode {
    const TreeNodeDispatch* dispatch;
};

class AnimatorTreeSelector {
public:
    void switchAnimation(int database, AnimationManager::Clip* clip, int blend,
                         AnimationManager::Clip* subClip, int filter);
    void setMainScale(float scale);
    void setSubScale(float scale);

    const void* vtable;
    TreeNode* nodes[6];         // +4
    int current;                // +28
};

class CharacterAnimator {
public:
    CharacterAnimator();
    ~CharacterAnimator();

    bool isMainAnimationEnded() const;
    bool isSubAnimationEnded() const;
    bool isAnimationEnded(bool main) const;
    void animate(glitch::scene::ISceneNode* node);
    void updateMotion(bool extract, bool store, int lockedAxes);
    void resetMotion(glitch::scene::ISceneNode* node, int time);
    bool setSubAnimation(const AnimationManager::Clip& clip, int blend);
    bool setMainAnimation(const AnimationManager::Clip& clip, int blend);
    bool setAnimationClip(const AnimationManager::Clip& clip, int blend);
    bool isCurrentSubAnimation(int animation) const;
    bool isCurrentMainAnimation(int animation) const;
    bool isCurrentAnimation(int animation, bool main) const;

    Data::AnimationSet animationSet;           // 0x000
    Character* character;                      // 0x2b8
    glitch::scene::ISceneNode* motionNode;     // 0x2bc
    int unknown2c0;                            // 0x2c0
    int unknown2c4;                            // 0x2c4
    unsigned char unknown2c8[8];
    void* tree;                                // 0x2d0
    AnimatorTreeSelector* selector;            // 0x2d4
    AnimationManager::Clip clip0;              // 0x2d8
    AnimationManager::Clip mainClip;           // 0x2f8
    AnimationManager::Clip subClip;            // 0x318
    AnimationManager::Clip clip3;              // 0x338
    AnimationManager::Clip clip4;              // 0x358
    int motionTime;                            // 0x378
    bool unknown37c;                           // 0x37c
    bool unknown37d;                           // 0x37d
    float timeScale;                           // 0x380
    bool enabled;                              // 0x384
    int priority;                              // 0x388
    glitch::core::vector3d<float> motion;      // 0x38c
    glitch::core::vector3d<float> lastPosition; // 0x398
};

// ---------------------------------------------------------------------------
// Bodies, retail address order.

CharacterAnimator::CharacterAnimator()
    : motionNode(0), unknown2c0(0), unknown2c4(0), tree(0), selector(0), motionTime(0),
      unknown37c(false), unknown37d(false), timeScale(1.0f), enabled(true), priority(125)
{
    subClip.anim = -2;
}

CharacterAnimator::~CharacterAnimator()
{
}

bool CharacterAnimator::isMainAnimationEnded() const
{
    return mainClip.finished;
}

bool CharacterAnimator::isSubAnimationEnded() const
{
    return subClip.finished;
}

bool CharacterAnimator::isAnimationEnded(bool main) const
{
    if (main)
        return isMainAnimationEnded();
    return isSubAnimationEnded();
}

void CharacterAnimator::animate(glitch::scene::ISceneNode* node)
{
    TreeNode* current = selector->nodes[selector->current];
    Control* control = current->dispatch->getControl(current);
    control->dispatch->apply(control, node, motionTime);
}

// Takes the motion since the stored position from the motion node, stores its position,
// then zeroes the locked axes of the node.
void CharacterAnimator::updateMotion(bool extract, bool store, int lockedAxes)
{
    glitch::core::vector3d<float> position = motionNode->getPosition();
    if (extract) {
        glitch::core::vector3d<float> delta = position - lastPosition;
        delta.Z = 0.0f;
        motion = delta;
    }
    if (store)
        lastPosition = position;
    switch (lockedAxes) {
    case 0:
        break;
    case 1:
        position.X = 0.0f;
        break;
    case 2:
        position.Y = 0.0f;
        break;
    case 3:
        position.Z = 0.0f;
        break;
    case 4:
        position.X = 0.0f;
        position.Y = 0.0f;
        break;
    case 5:
        position.X = 0.0f;
        position.Z = 0.0f;
        break;
    case 6:
        position.Y = 0.0f;
        position.Z = 0.0f;
        break;
    case 7:
        position.X = 0.0f;
        position.Y = 0.0f;
        position.Z = 0.0f;
        break;
    }
    motionNode->setPosition(position);
}

void CharacterAnimator::resetMotion(glitch::scene::ISceneNode* node, int time)
{
    animate(node);
    updateMotion(false, true, time);
}

// Animation -2 clears the sub layer, and -1 as the main animation means that none is set. A new
// sub clip starts as the main one when the main layer is empty.
bool CharacterAnimator::setSubAnimation(const AnimationManager::Clip& clip, int blend)
{
    const int current = subClip.anim;
    const int anim = clip.anim;
    if (anim != current) {
        if (mainClip.blendOut <= 0)
            blend = 0;
        if (anim != -2 || mainClip.anim == -1) {
            if (anim == -2 || mainClip.anim != -1) {
                subClip = clip;
                AnimatorTreeSelector* switcher = selector;
                const int database = character->getAnimationDataBaseID();
                const int filter = AnimationManager::getFilter(character->animationSet, mainClip, subClip);
                switcher->switchAnimation(database, &mainClip, blend, &subClip, filter);
            } else {
                mainClip = clip;
                if (AnimationManager::isSubAnimation(clip.clipId))
                    subClip = clip;
                selector->switchAnimation(character->getAnimationDataBaseID(), &mainClip, blend, 0, 0);
            }
        } else {
            selector->switchAnimation(character->getAnimationDataBaseID(), &mainClip, blend, 0, 0);
            subClip.anim = anim;
        }
        return true;
    }
    subClip.speed = clip.speed;
    selector->setSubScale(clip.speed);
    return false;
}

bool CharacterAnimator::setMainAnimation(const AnimationManager::Clip& clip, int blend)
{
    if (clip.anim == mainClip.anim) {
        mainClip.speed = clip.speed;
        selector->setMainScale(clip.speed);
        return false;
    }
    if (mainClip.blendIn == 8)
        blend = 0;
    mainClip = clip;
    if (AnimationManager::isFullAnimation(mainClip.clipId) || subClip.anim == -2) {
        subClip.anim = -2;
        selector->switchAnimation(character->getAnimationDataBaseID(), &mainClip, blend, 0, 0);
    } else {
        AnimatorTreeSelector* switcher = selector;
        const int database = character->getAnimationDataBaseID();
        const int filter = AnimationManager::getFilter(character->animationSet, mainClip, subClip);
        switcher->switchAnimation(database, &mainClip, blend, &subClip, filter);
    }
    return true;
}

bool CharacterAnimator::setAnimationClip(const AnimationManager::Clip& clip, int blend)
{
    if (!tree || clip.anim == -1)
        return false;
    const int scaledBlend = (int)((float)blend / timeScale);
    bool result;
    if (AnimationManager::isSubAnimation(clip.clipId)) {
        result = setSubAnimation(clip, scaledBlend);
    } else {
        result = setMainAnimation(clip, scaledBlend);
        if (result)
            character->updateSubAnimation();
    }
    return result;
}

bool CharacterAnimator::isCurrentSubAnimation(int animation) const
{
    const int current = subClip.clipId;
    const int requested = AnimationManager::getInstance()->getAnimation(animationSet, animation);
    return current - requested == 0;
}

bool CharacterAnimator::isCurrentMainAnimation(int animation) const
{
    if (animation >= 0)
        return mainClip.clipId == AnimationManager::getInstance()->getAnimation(animationSet, animation);
    return mainClip.anim == animation;
}

bool CharacterAnimator::isCurrentAnimation(int animation, bool main) const
{
    if (main)
        return isCurrentMainAnimation(animation);
    return isCurrentSubAnimation(animation);
}
