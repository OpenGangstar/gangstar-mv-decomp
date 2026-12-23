// CharacterAnimator.cpp: one source for the retail translation unit CharacterAnimator.cpp
// (STT_FILE #13518, Game/Gangstar), verified in per-TU mode (miami_tu_v1). It merges the
// CharacterAnimator bodies of the former units CharacterAnimatorConstructor.cpp,
// AnimationTrivialCtors.cpp, AnimatorTinyAccessors.cpp, CharacterAnimatorQueries.cpp,
// CharacterMisc.cpp and CharacterAnimatorSubAnimation.cpp, and the unintegrated legacy-b
// units CharacterAnimatorSetMainAnimation.cpp and CharacterAnimatorSetAnimationClip.cpp, on
// one class view. Functions appear in retail address order.
// Not reconstructed here yet: updateMotion (draft in
// nonmatching/characters/CharacterAnimatorUpdateMotion.cpp), updateAnimation,
// setSubAnimation and the static initializer.
// Not reconstructed here yet: updateMotion, updateAnimation, setSubAnimation and
// isCurrentMainAnimation.
//
// Reconstructed from Miami retail assembly (no West Coast Hustle counterpart for most
// bodies). Partial Miami ABI views only; field names are provisional.
//
// Layout: the animator embeds a Data::AnimationSet at offset 0 (its vtable is installed
// first; it has no virtual destructor, so ~CharacterAnimator is empty), the owning character
// at +0x2b8, the animation tree at +0x2d0 and its selector at +0x2d4, then five 32-byte
// animation clips from +0x2d8: +0x2f8 is the main clip and +0x318 the sub clip, which
// starts at animation -2. GCC 4.4 emits identical complete (C1) and base (C2) bodies.

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
};
}
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
}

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
namespace scene {
class ISceneNode;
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

void CharacterAnimator::resetMotion(glitch::scene::ISceneNode* node, int time)
{
    animate(node);
    updateMotion(false, true, time);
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
