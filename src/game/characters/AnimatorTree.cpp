// AnimatorTree.cpp translation unit (Miami file symbol #13408).
// Reconstructed from Miami retail assembly (no WCH counterpart).
//
// AnimatorTreeSelector owns six animator trees. Each tree is a nested
// AnimatorTreeNode object; selectTree reads it as a flat table of
// (id, animator) pairs and rebinds the animator, blender, mixer and snapshot
// slots from it. The tree node classes are header templates (WEAK in retail).
// Partial Miami ABI views only; slot and field names are provisional.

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

extern "C" float fabsf(float value);

void* CustomAlloc(unsigned int size);
void* CustomAlloc(unsigned int size, const char* file, int line, int hint);
void CustomFree(void* pointer, int hint);
void GlitchFree(void* pointer);
extern "C" void* memmove(void* destination, const void* source, unsigned int size);

inline void* operator new(unsigned int size, const char* file, int line, int hint)
{
    return CustomAlloc(size, file, line, hint);
}
void operator delete(void* pointer) throw();

namespace std { template <class T, class A> class vector; }

namespace glitch {
struct SEvent;

namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT };
}
namespace core {
template <class T, memory::E_MEMORY_HINT Hint> class SAllocator;
}

// The animator classes follow src/game/rendering/CustomSceneNodeAnimator.cpp, which defines
// their key functions and vtables. The reference count lives in a non-polymorphic base so
// that a complete-object constructor stores it before the IReferenceCounted vptr.
struct SReferenceCount {
    SReferenceCount() : referenceCount(1) {}
    mutable int referenceCount;
};

class IReferenceCounted : public SReferenceCount {
public:
    virtual ~IReferenceCounted() {}
    virtual void onDelete();
    void grab() const { ++referenceCount; }
    void drop() const;
};

class IEventReceiver {
public:
    virtual ~IEventReceiver();
    virtual bool onEvent(const SEvent& event) = 0;
};

namespace io {
class IAttributes;
struct SAttributeReadWriteOptions;

class IAttributeExchangingObject : public virtual IReferenceCounted {
public:
    virtual void serializeAttributes(IAttributes* out, SAttributeReadWriteOptions* options) const;
    virtual void deserializeAttributes(IAttributes* in, SAttributeReadWriteOptions* options);
    virtual ~IAttributeExchangingObject();
};
}

namespace scene {
class ISceneNode;
class ITimelineController;

class ISceneNodeAnimator : public io::IAttributeExchangingObject, public IEventReceiver {
public:
    virtual ~ISceneNodeAnimator();
    virtual void animateNode(ISceneNode* node, unsigned int time) = 0;
    virtual void updateTime(unsigned int time);
    virtual ISceneNodeAnimator* createClone() = 0;
    virtual bool isEventReceiverEnabled() const;
    virtual bool onEvent(const SEvent& event);
    virtual int getType() const;
    virtual void onBind(ISceneNode* node);
    virtual void onUnbind(ISceneNode* node);
    virtual void setAnimationClip(int index);
    virtual void setAnimationClip(const char* name);
    virtual int getAnimationClipIndex(const char* name);
    virtual void setTimelineCtrl(ITimelineController* controller);
    virtual const ITimelineController* getTimelineCtrl() const;
    virtual ITimelineController* getTimelineCtrl();
    virtual int getLength() const;
    virtual void computeAnimationValues(unsigned int time);
    virtual void applyAnimationValues(unsigned int time);
};
}

namespace collada {
struct SChannel;
class IAnimationTrackEx;
namespace animation_track { class CApplicatorInfo; }

class ISceneNodeAnimator : public scene::ISceneNodeAnimator {
public:
    ISceneNodeAnimator();
    virtual void serializeAttributes(io::IAttributes* out, io::SAttributeReadWriteOptions* options) const;
    virtual void deserializeAttributes(io::IAttributes* in, io::SAttributeReadWriteOptions* options);
    virtual ~ISceneNodeAnimator();
    virtual void updateTime(unsigned int time);
    virtual scene::ISceneNodeAnimator* createClone();
    virtual void onBind(scene::ISceneNode* node);
    virtual void onUnbind(scene::ISceneNode* node);
    virtual int getLength() const;
    virtual void* getAnimationTrack(int index) = 0;
    virtual IAnimationTrackEx* getAnimationTrackEx(int index) = 0;
    virtual bool hasCompatibleTarget(const SChannel& channel);
    virtual void setCompatibleTarget(const SChannel& channel, void* target);
    virtual void setTarget(const char* name, void* target);
    virtual void setTarget(int index, void* target, const animation_track::CApplicatorInfo* info) = 0;
    virtual const char* getBindURI(int index) = 0;
    virtual int getTargetCount() = 0;
    virtual int getTargetSize(int index) = 0;
    virtual int getTargetsSize() = 0;
    virtual void getAnimationValue(int track, int index, void* value) = 0;
    virtual bool isTrackEnabled(int index);
    virtual void onUnbindAll();
};

class CSceneNodeAnimatorSet : public ISceneNodeAnimator {
private:
    unsigned char unknown8[80];
};
} // namespace collada
} // namespace glitch

void* GlitchAlloc(unsigned int size, glitch::memory::E_MEMORY_HINT hint);

class AnimationManager {
public:
    struct Clip {
        bool loop;                              // +0
        bool playing;                           // +1
        unsigned char unknown02[8 - 2];
        int clip;                               // +8
        unsigned char unknown0c[16 - 12];
        float scale;                            // +16
        int syncGroup;                          // +20
        int animation;                          // +24
    };

    static bool isBlend2Animation(int animation);
    static bool isBlend9Animation(int animation);
    static bool isSynchronizable(int animation, int other);
};

class CustomSceneNodeAnimatorFilter {
public:
    CustomSceneNodeAnimatorFilter() : start(0), end(0), enabled(false) {}
    virtual ~CustomSceneNodeAnimatorFilter();
    void setFilter(int start, int end, bool enabled);

    int start;    // +4
    int end;      // +8
    bool enabled; // +12
};

class CustomSceneNodeAnimatorSet : public glitch::collada::CSceneNodeAnimatorSet,
                                   public CustomSceneNodeAnimatorFilter {
};

class CustomSceneNodeAnimatorSnapShot : public CustomSceneNodeAnimatorSet {
public:
    void GetBufferFrom(CustomSceneNodeAnimatorSnapShot* other);
    void CaptureFrame();
    void PrepareForCapture(glitch::scene::ISceneNode* node);
};

// STLport vector storage. push_back takes the overflow path through
// _M_insert_overflow, which GCC specialised into a local IPA clone per element
// type in retail (see insertAnimatorOverflow and insertFilterOverflow).
template<class T> struct PointerVector {
    PointerVector() : start(0), finish(0), endOfStorage(0) {}

    T* start;
    T* finish;
    T* endOfStorage;
};

typedef glitch::collada::ISceneNodeAnimator* AnimatorPointer;
typedef CustomSceneNodeAnimatorFilter* FilterPointer;

static void insertAnimatorOverflow(PointerVector<AnimatorPointer>* vector,
    AnimatorPointer* position, const AnimatorPointer& value, unsigned int fillLength, bool atEnd);
static void insertFilterOverflow(PointerVector<FilterPointer>* vector,
    FilterPointer* position, const FilterPointer& value, unsigned int fillLength, bool atEnd);

inline void pushBack(PointerVector<AnimatorPointer>& vector, const AnimatorPointer& value)
{
    if (vector.finish != vector.endOfStorage) {
        *vector.finish = value;
        ++vector.finish;
    } else {
        insertAnimatorOverflow(&vector, vector.finish, value, 1, true);
    }
}

inline void pushBack(PointerVector<FilterPointer>& vector, const FilterPointer& value)
{
    if (vector.finish != vector.endOfStorage) {
        *vector.finish = value;
        ++vector.finish;
    } else {
        insertFilterOverflow(&vector, vector.finish, value, 1, true);
    }
}

namespace glitch {
namespace collada {
// No constructor is declared: retail clears the whole base before constructing it, which is
// the value-initialization of a class whose default constructor is implicit.
class CSceneNodeAnimatorBlender : public ISceneNodeAnimator {
public:
    virtual ~CSceneNodeAnimatorBlender();
    virtual void animateNode(scene::ISceneNode* node, unsigned int time);
    virtual int getLength() const;
    virtual void computeAnimationValues(unsigned int time);
    virtual void applyAnimationValues(unsigned int time);
    virtual void* getAnimationTrack(int index);
    virtual IAnimationTrackEx* getAnimationTrackEx(int index);
    virtual void setTarget(int index, void* target, const animation_track::CApplicatorInfo* info);
    virtual const char* getBindURI(int index);
    virtual int getTargetCount();
    virtual int getTargetSize(int index);
    virtual int getTargetsSize();
    virtual void getAnimationValue(int track, int index, void* value);
    virtual void compile(std::vector<unsigned char, core::SAllocator<unsigned char, memory::EMH_DEFAULT> >* out);

protected:
    unsigned char unknown8[0x24 - 8];
    bool dirty;                                      // +0x24
    PointerVector< ::AnimatorPointer> animators;     // +0x28
    PointerVector<float> weights;                    // +0x34
    PointerVector<void*> unknown40;                  // +0x40
    PointerVector<void*> applicators;                // +0x4c
    PointerVector<void*> targets;                    // +0x58
    PointerVector<void*> caches;                     // +0x64
};
} // namespace collada
} // namespace glitch

typedef std::vector<unsigned char, glitch::core::SAllocator<unsigned char, glitch::memory::EMH_DEFAULT> >
    BlendingBuffer;

class CustomSceneNodeAnimatorBlender : public glitch::collada::CSceneNodeAnimatorBlender,
                                       public CustomSceneNodeAnimatorFilter {
public:
    CustomSceneNodeAnimatorBlender() : glitch::collada::CSceneNodeAnimatorBlender() {}
    virtual ~CustomSceneNodeAnimatorBlender();
    virtual void computeAnimationValues(unsigned int time);
    virtual void applyAnimationValues(unsigned int time);

    void addAnimator(glitch::collada::ISceneNodeAnimator* animator)
    {
        dirty = true;
        animator->grab();
        pushBack(animators, animator);
    }
    void addFilter(CustomSceneNodeAnimatorFilter* filter) { pushBack(filters, filter); }
    float* getWeights() { return weights.start; }

private:
    PointerVector<FilterPointer> filters; // +128
};

class SceneAnimationSet {
public:
    CustomSceneNodeAnimatorSet* createSceneNodeAnimatorSet();
    CustomSceneNodeAnimatorSnapShot* createSceneNodeAnimatorSnapShot();
    BlendingBuffer* getBlendingBuffer(int depth, glitch::collada::CSceneNodeAnimatorBlender* blender);
};

// Clip control of an animator.
class ClipControl {
public:
    virtual void unknownSlot0();
    virtual void unknownSlot1();
    virtual void unknownSlot2();
    virtual void setFrame(int frame);           // +12
    virtual void setClip(int clip);             // +16
    virtual void unknownSlot5();
    virtual void unknownSlot6();
    virtual void unknownSlot7();
    virtual void unknownSlot8();
    virtual void unknownSlot9();
    virtual void unknownSlot10();
    virtual int getFrame();                     // +44
    virtual void unknownSlot12();
    virtual void unknownSlot13();
    virtual int getClip();                      // +56
    virtual void unknownSlot15();
    virtual void setLoop(int loop);             // +64
    virtual int getLoop();                      // +68
    virtual void setScale(float scale);         // +72
    virtual float getScale();                   // +76

    int frame;                                  // +4
    unsigned char unknown08[16 - 8];
    int firstFrame;                             // +16
};

class Animator {
public:
    virtual void unknownSlot0();
    virtual void unknownSlot1();
    virtual void unknownSlot2();
    virtual void unknownSlot3();
    virtual void unknownSlot4();
    virtual void unknownSlot5();
    virtual void unknownSlot6();
    virtual void unknownSlot7();
    virtual void unknownSlot8();
    virtual void unknownSlot9();
    virtual void unknownSlot10();
    virtual void unknownSlot11();
    virtual void unknownSlot12();
    virtual void unknownSlot13();
    virtual void unknownSlot14();
    virtual void unknownSlot15();
    virtual void unknownSlot16();
    virtual ClipControl* getControl();          // +68

    unsigned char unknown04[88 - 4];
    CustomSceneNodeAnimatorFilter filter;       // +88
};

class Blender {
public:
    unsigned char unknown00[52];
    float* weights;                             // +52
    unsigned char unknown38[112 - 56];
    CustomSceneNodeAnimatorFilter filter;       // +112
};

class AnimatorTreeNode {
public:
    virtual ~AnimatorTreeNode() {}
    virtual glitch::collada::ISceneNodeAnimator* getAnimator() = 0;
};

template<class T> class TypedAnimatorTreeNode : public AnimatorTreeNode {
public:
    TypedAnimatorTreeNode() {}
    virtual ~TypedAnimatorTreeNode() { animator->drop(); }
    virtual T* getAnimator() { return animator; }

protected:
    T* animator; // +4, owning reference
};

class AnimatorTreeNodeSet : public TypedAnimatorTreeNode<CustomSceneNodeAnimatorSet> {
public:
    // Retail calls this inline constructor out of line (WEAK copy here).
    __attribute__((noinline)) AnimatorTreeNodeSet(glitch::scene::ISceneNode* node, SceneAnimationSet* set, int)
    {
        animator = set->createSceneNodeAnimatorSet();
        animator->onBind(node);
    }
    virtual ~AnimatorTreeNodeSet() {}
};

class AnimatorTreeNodeSnapShot : public TypedAnimatorTreeNode<CustomSceneNodeAnimatorSnapShot> {
public:
    AnimatorTreeNodeSnapShot(glitch::scene::ISceneNode* node, SceneAnimationSet* set, int)
    {
        animator = set->createSceneNodeAnimatorSnapShot();
        animator->PrepareForCapture(node);
    }
    virtual ~AnimatorTreeNodeSnapShot() {}
};

// A TypedAnimatorTreeNode over a CustomSceneNodeAnimatorBlender that owns its
// two child nodes by value (first at +8, second after it). Each destructor
// destroys the second child, then the first, then the base node. Set and
// snapshot children inline; nested blender children call their own D1 (the
// blender destructor is never inlined).
// The constructor's allocation site is AnimatorTree.h, line 78.
#define ANIMATOR_TREE_FILE "..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\/AnimatorTree.h"

template<class A, class B> class AnimatorTreeNodeBlender : public TypedAnimatorTreeNode<CustomSceneNodeAnimatorBlender> {
public:
    AnimatorTreeNodeBlender(glitch::scene::ISceneNode* node, SceneAnimationSet* set, int depth)
        : first(node, set, depth + 1), second(node, set, depth + 1)
    {
        animator = new (ANIMATOR_TREE_FILE, 78, 1) CustomSceneNodeAnimatorBlender();
        animator->addAnimator(first.getAnimator());
        animator->addAnimator(second.getAnimator());
        animator->addFilter(first.getAnimator());
        animator->addFilter(second.getAnimator());
        animator->compile(set->getBlendingBuffer(depth, animator));
        animator->getWeights()[0] = 0.5f;
        animator->getWeights()[1] = 0.5f;
        animator->onBind(node);
    }
    virtual ~AnimatorTreeNodeBlender() __attribute__((noinline)) {}

private:
    A first;  // +8
    B second; // +8 + sizeof(A)
};

typedef AnimatorTreeNodeBlender<AnimatorTreeNodeSet, AnimatorTreeNodeSet> BlenderSetSet;
typedef AnimatorTreeNodeBlender<BlenderSetSet, AnimatorTreeNodeSet> BlenderSetSetSet;
typedef AnimatorTreeNodeBlender<AnimatorTreeNodeSet, BlenderSetSetSet> BlenderSetNested;
typedef AnimatorTreeNodeBlender<AnimatorTreeNodeSet, AnimatorTreeNodeSnapShot> BlenderSetSnapShot;
typedef AnimatorTreeNodeBlender<BlenderSetSet, AnimatorTreeNodeSnapShot> BlenderSetSetSnapShot;
typedef AnimatorTreeNodeBlender<BlenderSetNested, AnimatorTreeNodeSnapShot> BlenderNestedSnapShot;

// selectTree's view of a tree: (id, animator) pairs laid over the nested nodes.
struct TreeNode {
    int id;
    void* node;
};

// The part of an animator that holds its interpolation switch.
struct InterpolationState {
    unsigned char unknown0[12];
    int disabled; // +12
};

class AnimatorTreeSelector {
public:
    AnimatorTreeSelector();
    virtual ~AnimatorTreeSelector();

    void resetAnimators();
    void resetBlenders();
    void reset();
    void setAnimatorClip(int animator, int clip);
    void setBlenderWeight(int blender, int index, float weight);
    void setMainScale(float scale);
    void setSubScale(float scale);
    void enableInterpolation(bool enable);
    void setBlend9Weights(int base, float x, float y);
    void setBlend2Weights(int clip, float x, float y);
    void setBlend2_5Weights(int clip, float amount, float direction);
    void createTrees(glitch::scene::ISceneNode* node, SceneAnimationSet* set, bool blend, bool snapShot);
    void selectTree(bool sub, bool keepState);
    void switchAnimation(int filterStart, AnimationManager::Clip* main, int transition,
                         AnimationManager::Clip* sub, int filterEnd);
    bool update(int elapsed, int animation, int other);

private:
    enum { TREE_COUNT = 6 };

    AnimatorTreeNode* trees[TREE_COUNT];        // +4
    int current;                                // +28
    Animator* animators[5];                     // +32
    Blender* blenders[4];                       // +52
    Blender* mixer;                             // +68
    CustomSceneNodeAnimatorSnapShot* snapshot;  // +72
    int blendRemaining;                         // +76
    int blendDuration;                          // +80
    int baseTree;                               // +84
};

AnimatorTreeSelector::~AnimatorTreeSelector()
{
    for (int i = 0; i < TREE_COUNT; ++i)
        delete trees[i];
}

void AnimatorTreeSelector::resetAnimators()
{
    animators[0] = 0;
    animators[1] = 0;
    animators[2] = 0;
    animators[3] = 0;
    animators[4] = 0;
}

void AnimatorTreeSelector::resetBlenders()
{
    blenders[0] = 0;
    blenders[1] = 0;
    blenders[2] = 0;
    blenders[3] = 0;
}

void AnimatorTreeSelector::reset()
{
    current = -1;
    mixer = 0;
    snapshot = 0;
    baseTree = 0;
    resetAnimators();
    resetBlenders();
    blendRemaining = 0;
    blendDuration = 0;
}

AnimatorTreeSelector::AnimatorTreeSelector()
    : current(-1), mixer(0), snapshot(0), baseTree(0)
{
    resetAnimators();
    resetBlenders();
    for (int i = 0; i < TREE_COUNT; ++i)
        trees[i] = 0;
}

void AnimatorTreeSelector::setAnimatorClip(int index, int clip)
{
    if (Animator* animator = animators[index])
        animator->getControl()->setClip(clip);
}

void AnimatorTreeSelector::setBlenderWeight(int blender, int index, float weight)
{
    if (Blender* target = blenders[blender])
        target->weights[index] = weight;
}

void AnimatorTreeSelector::setMainScale(float scale)
{
    if (Animator* animator = animators[0])
        animator->getControl()->setScale(scale);
}

void AnimatorTreeSelector::setSubScale(float scale)
{
    if (Animator* animator = animators[1])
        animator->getControl()->setScale(scale);
}

static inline int opposite(bool value)
{
    return !value;
}

static inline void setInterpolationDisabled(TreeNode* nodes, int index, int disabled)
{
    static_cast<InterpolationState*>(nodes[index].node)->disabled = disabled;
}

// Switches interpolation on or off in every animator of the trees.
void AnimatorTreeSelector::enableInterpolation(bool enable)
{
    const int disabled = opposite(enable);
    InterpolationState* first =
        static_cast<InterpolationState*>(reinterpret_cast<TreeNode*>(trees[0])[0].node);
    if (first->disabled == disabled)
        return;
    first->disabled = disabled;
    if (TreeNode* nodes = reinterpret_cast<TreeNode*>(trees[2])) {
        setInterpolationDisabled(nodes, 1, disabled);
        setInterpolationDisabled(nodes, 2, disabled);
        setInterpolationDisabled(nodes, 0, disabled);
    }
    if (TreeNode* nodes = reinterpret_cast<TreeNode*>(trees[1])) {
        setInterpolationDisabled(nodes, 1, disabled);
        setInterpolationDisabled(nodes, 2, disabled);
        setInterpolationDisabled(nodes, 0, disabled);
    }
    if (TreeNode* nodes = reinterpret_cast<TreeNode*>(trees[3])) {
        setInterpolationDisabled(nodes, 2, disabled);
        setInterpolationDisabled(nodes, 3, disabled);
        setInterpolationDisabled(nodes, 1, disabled);
        setInterpolationDisabled(nodes, 4, disabled);
        setInterpolationDisabled(nodes, 0, disabled);
    }
    if (TreeNode* nodes = reinterpret_cast<TreeNode*>(trees[4])) {
        setInterpolationDisabled(nodes, 1, disabled);
        setInterpolationDisabled(nodes, 4, disabled);
        setInterpolationDisabled(nodes, 5, disabled);
        setInterpolationDisabled(nodes, 3, disabled);
        setInterpolationDisabled(nodes, 6, disabled);
        setInterpolationDisabled(nodes, 2, disabled);
        setInterpolationDisabled(nodes, 0, disabled);
    }
    if (TreeNode* nodes = reinterpret_cast<TreeNode*>(trees[5])) {
        setInterpolationDisabled(nodes, 2, disabled);
        setInterpolationDisabled(nodes, 5, disabled);
        setInterpolationDisabled(nodes, 6, disabled);
        setInterpolationDisabled(nodes, 4, disabled);
        setInterpolationDisabled(nodes, 7, disabled);
        setInterpolationDisabled(nodes, 3, disabled);
        setInterpolationDisabled(nodes, 1, disabled);
        setInterpolationDisabled(nodes, 8, disabled);
        setInterpolationDisabled(nodes, 0, disabled);
    }
}

// The eight 2D sectors pick two directional clips around the base clip and
// weight them by the barycentric coordinates of (x, y) in the triangle spanned
// by their unit directions.
void AnimatorTreeSelector::setBlend9Weights(int base, float x, float y)
{
    const int back = base - 1;
    const int left = base + 1;
    const int backLeft = base + 2;
    const int frontLeft = base + 3;
    const int right = base + 4;
    const int backRight = base + 5;
    const int frontRight = base + 6;
    const int front = base + 7;
    const float sx = x < 0.0f ? -1.0f : 1.0f;
    const float sy = y < 0.0f ? -1.0f : 1.0f;
    const float side = sx * y - sy * x;
    float ax, ay, bx, by;
    if (x >= 0.0f) {
        if (y >= 0.0f) {
            if (side >= 0.0f) {
                setAnimatorClip(2, frontRight);
                setAnimatorClip(3, front);
                ax = 1.0f; ay = 1.0f; bx = 0.0f; by = 1.0f;
            } else {
                setAnimatorClip(2, right);
                setAnimatorClip(3, frontRight);
                ax = 1.0f; ay = 0.0f; bx = 1.0f; by = 1.0f;
            }
        } else {
            if (side >= 0.0f) {
                setAnimatorClip(2, right);
                setAnimatorClip(3, backRight);
                ax = 1.0f; ay = 0.0f; bx = 1.0f; by = -1.0f;
            } else {
                setAnimatorClip(2, backRight);
                setAnimatorClip(3, back);
                ax = 1.0f; ay = -1.0f; bx = 0.0f; by = -1.0f;
            }
        }
    } else {
        if (y >= 0.0f) {
            if (side >= 0.0f) {
                setAnimatorClip(2, left);
                setAnimatorClip(3, frontLeft);
                ax = -1.0f; ay = 0.0f; bx = -1.0f; by = 1.0f;
            } else {
                setAnimatorClip(2, frontLeft);
                setAnimatorClip(3, front);
                ax = -1.0f; ay = 1.0f; bx = 0.0f; by = 1.0f;
            }
        } else {
            if (side >= 0.0f) {
                setAnimatorClip(2, backLeft);
                setAnimatorClip(3, back);
                ax = -1.0f; ay = -1.0f; bx = 0.0f; by = -1.0f;
            } else {
                setAnimatorClip(2, left);
                setAnimatorClip(3, backLeft);
                ax = -1.0f; ay = 0.0f; bx = -1.0f; by = -1.0f;
            }
        }
    }
    const float det = ax * by - ay * bx;
    const float u = (by * x - bx * y) / det + 0.01f;
    const float v = (-ay * x + ax * y) / det - 0.01f;
    setBlenderWeight(1, 0, u + v);
    setBlenderWeight(1, 1, 1.0f - (u + v));
    setBlenderWeight(2, 0, u);
    setBlenderWeight(2, 1, v);
}

void AnimatorTreeSelector::setBlend2Weights(int clip, float x, float y)
{
    if (x > 0.0f)
        setAnimatorClip(2, clip + 2);
    else if (x < 0.0f)
        setAnimatorClip(2, clip + 1);
    else
        setAnimatorClip(2, clip);
    if (y > 0.0f)
        setAnimatorClip(3, clip + 4);
    else if (y < 0.0f)
        setAnimatorClip(3, clip + 3);
    else
        setAnimatorClip(3, clip);
    float absX = fabsf(x);
    float absY = fabsf(y);
    float sum = absX + absY;
    setBlenderWeight(1, 0, fabsf(sum));
    setBlenderWeight(1, 1, fabsf(1.0f - sum));
    setBlenderWeight(2, 0, absX);
    setBlenderWeight(2, 1, absY);
}

void AnimatorTreeSelector::setBlend2_5Weights(int clip, float amount, float direction)
{
    if (direction > 0.0f) {
        setAnimatorClip(2, clip + 1);
        setAnimatorClip(3, clip + 1);
    } else if (direction < 0.0f) {
        setAnimatorClip(2, clip + 2);
        setAnimatorClip(3, clip + 2);
    } else {
        setAnimatorClip(2, clip);
        setAnimatorClip(3, clip);
    }
    float weight = amount / 160.0f;
    if (weight > 1.0f)
        weight = 1.0f;
    setBlenderWeight(1, 0, weight);
    setBlenderWeight(1, 1, 1.0f - weight);
    setBlenderWeight(2, 0, 0.5f);
    setBlenderWeight(2, 1, 0.5f);
}

// Switches to tree (base + sub). When keepState is set, each new node copies
// the clip, frame, loop, scale, weight and filter state of the node that held
// its slot before.
void AnimatorTreeSelector::selectTree(bool sub, bool keepState)
{
    int tree = baseTree;
    if (sub)
        tree++;
    if (current == tree)
        return;
    Animator* oldAnimators[5];
    Blender* oldBlenders[4];
    for (int i = 0; i < 5; i++)
        oldAnimators[i] = animators[i];
    oldBlenders[0] = blenders[0];
    oldBlenders[1] = blenders[1];
    oldBlenders[2] = blenders[2];
    oldBlenders[3] = blenders[3];
    Blender* oldMixer = mixer;
    CustomSceneNodeAnimatorSnapShot* oldSnapshot = snapshot;
    current = tree;
    resetAnimators();
    resetBlenders();
    mixer = 0;
    snapshot = 0;
    if (current == 0) {
        TreeNode* nodes = reinterpret_cast<TreeNode*>(trees[0]);
        animators[0] = (Animator*)nodes[0].node;
    } else if (current == 1) {
        TreeNode* nodes = reinterpret_cast<TreeNode*>(trees[1]);
        mixer = (Blender*)nodes[0].node;
        animators[0] = (Animator*)nodes[1].node;
        snapshot = (CustomSceneNodeAnimatorSnapShot*)nodes[2].node;
    } else if (current == 2) {
        TreeNode* nodes = reinterpret_cast<TreeNode*>(trees[2]);
        blenders[0] = (Blender*)nodes[0].node;
        animators[0] = (Animator*)nodes[1].node;
        animators[1] = (Animator*)nodes[2].node;
    } else if (current == 3) {
        TreeNode* nodes = reinterpret_cast<TreeNode*>(trees[3]);
        mixer = (Blender*)nodes[0].node;
        blenders[0] = (Blender*)nodes[1].node;
        animators[0] = (Animator*)nodes[2].node;
        animators[1] = (Animator*)nodes[3].node;
        snapshot = (CustomSceneNodeAnimatorSnapShot*)nodes[4].node;
    } else if (current == 4) {
        TreeNode* nodes = reinterpret_cast<TreeNode*>(trees[4]);
        blenders[0] = (Blender*)nodes[0].node;
        animators[0] = (Animator*)nodes[1].node;
        blenders[1] = (Blender*)nodes[2].node;
        animators[1] = (Animator*)nodes[6].node;
        blenders[2] = (Blender*)nodes[3].node;
        animators[2] = (Animator*)nodes[4].node;
        animators[3] = (Animator*)nodes[5].node;
    } else if (current == 5) {
        TreeNode* nodes = reinterpret_cast<TreeNode*>(trees[5]);
        mixer = (Blender*)nodes[0].node;
        blenders[0] = (Blender*)nodes[1].node;
        animators[0] = (Animator*)nodes[2].node;
        blenders[1] = (Blender*)nodes[3].node;
        animators[1] = (Animator*)nodes[7].node;
        blenders[2] = (Blender*)nodes[4].node;
        animators[2] = (Animator*)nodes[5].node;
        animators[3] = (Animator*)nodes[6].node;
        snapshot = (CustomSceneNodeAnimatorSnapShot*)nodes[8].node;
    }
    if (!keepState)
        return;
    for (int i = 0; i < 5; i++) {
        Animator* old = oldAnimators[i];
        if (old && animators[i]) {
            animators[i]->getControl()->setClip(old->getControl()->getClip());
            animators[i]->getControl()->setFrame(old->getControl()->frame);
            animators[i]->getControl()->setLoop(old->getControl()->getLoop());
            animators[i]->getControl()->setScale(old->getControl()->getScale());
            animators[i]->filter.setFilter(old->filter.start, old->filter.end, old->filter.enabled);
        }
    }
    for (int i = 0; i < 4; i++) {
        Blender* old = oldBlenders[i];
        if (old && blenders[i]) {
            blenders[i]->weights[0] = old->weights[0];
            blenders[i]->weights[1] = old->weights[1];
            blenders[i]->filter.setFilter(old->filter.start, old->filter.end, old->filter.enabled);
        }
    }
    if (oldMixer && mixer) {
        mixer->weights[0] = oldMixer->weights[0];
        mixer->weights[1] = oldMixer->weights[1];
    }
    if (oldSnapshot && snapshot)
        snapshot->GetBufferFrom(oldSnapshot);
}

bool AnimatorTreeSelector::update(int elapsed, int animation, int other)
{
    if (!trees[0])
        return false;
    if (animators[1] && AnimationManager::isSynchronizable(animation, other)) {
        int currentTime = animators[0]->getControl()->getFrame();
        int length = animators[0]->getControl()->frame;
        int nextTime = animators[1]->getControl()->getFrame() + length;
        animators[1]->getControl()->setFrame(nextTime - currentTime);
    }
    Blender* node = mixer;
    if (!node)
        return false;
    if (blendRemaining <= 0)
        return false;
    blendRemaining -= elapsed;
    if (blendRemaining <= 0) {
        blendDuration = 0;
        blendRemaining = 0;
        selectTree(false, true);
        return true;
    }
    float weight = (float)blendRemaining / (float)blendDuration;
    node->weights[0] = 1.0f - weight;
    mixer->weights[1] = weight;
    return true;
}

// Inferred only from the branch estimates that retail's block order needs; retail holds no
// trace of these names. GCC inlines the empty function after it has estimated the branches,
// so a call leaves no code but makes its branch less likely.
template <typename T>
struct AnimatorTreeTrace {
    static void event() {}
};
extern template struct AnimatorTreeTrace<int>;

static inline void trace(void (*event)())
{
    event();
}

void AnimatorTreeSelector::switchAnimation(int filterStart, AnimationManager::Clip* main,
                                           int transition, AnimationManager::Clip* sub,
                                           int filterEnd)
{
    baseTree = 0;
    bool blend2 = false;
    if (AnimationManager::isBlend2Animation(main->animation)) {
        blend2 = true;
        sub = main;
        filterEnd = 0;
    }

    int clip2;
    int clip3;
    if (sub) {
        if (AnimationManager::isBlend9Animation(sub->animation) ||
            AnimationManager::isBlend2Animation(sub->animation)) {
            baseTree = 4;
            clip2 = sub->clip;
            clip3 = sub->clip;
        } else if (sub->clip >= 0) {
            baseTree = 2;
        }
    }

    int mainFrame = 0;
    if (animators[0] && main->loop &&
        main->clip == animators[0]->getControl()->getClip())
        mainFrame = animators[0]->getControl()->frame;

    bool hasSub = sub != 0;
    float weight0 = 0.5f;
    float weight1 = 0.5f;
    float weight2 = 0.5f;
    float weight3 = 0.5f;
    int subFrame = 0;
    if (hasSub) {
        const bool playing = animators[1] != 0;
        bool synchronizable = false;
        if (playing)
            synchronizable = AnimationManager::isSynchronizable(main->syncGroup, sub->syncGroup);
        else
            trace(AnimatorTreeTrace<int>::event);
        if (synchronizable) {
            int start = animators[0]->getControl()->getFrame();
            int frame = animators[0]->getControl()->frame;
            subFrame = frame + animators[1]->getControl()->getFrame() - start;
            if (baseTree == 4) {
                weight0 = blenders[1]->weights[0];
                weight1 = blenders[1]->weights[1];
                weight2 = blenders[2]->weights[0];
                weight3 = blenders[2]->weights[1];
            }
        } else if (playing && sub->clip == animators[1]->getControl()->getClip()) {
            subFrame = animators[1]->getControl()->frame;
            if (baseTree == 4) {
                weight0 = blenders[1]->weights[0];
                weight1 = blenders[1]->weights[1];
                weight2 = blenders[2]->weights[0];
                weight3 = blenders[2]->weights[1];
            }
        }
    }

    selectTree(transition > 0, false);

    if (blenders[0]) {
        if (blend2) {
            blenders[0]->weights[0] = 0.0f;
            blenders[0]->weights[1] = 1.0f;
        } else {
            blenders[0]->weights[0] = 0.5f;
            blenders[0]->weights[1] = 0.5f;
        }
    }

    main->playing = true;
    animators[0]->getControl()->setClip(main->clip);
    animators[0]->getControl()->setLoop(main->loop);
    animators[0]->getControl()->setScale(main->scale);
    if (mainFrame)
        animators[0]->getControl()->setFrame(mainFrame);
    else
        animators[0]->getControl()->setFrame(animators[0]->getControl()->firstFrame);
    animators[0]->filter.setFilter(filterStart, filterEnd, false);

    // The null test is inferred as well; GCC removes it after it has estimated the branches.
    if (hasSub) {
        if (this) {
            if (sub->clip >= 0) {
                sub->playing = true;
                animators[1]->getControl()->setClip(sub->clip);
                animators[1]->getControl()->setLoop(sub->loop);
                animators[1]->getControl()->setScale(sub->scale);
                if (baseTree == 4) {
                    animators[2]->getControl()->setClip(clip2);
                    animators[3]->getControl()->setClip(clip3);
                }
                if (subFrame == 0) {
                    animators[1]->getControl()->setFrame(animators[1]->getControl()->firstFrame);
                } else {
                    animators[1]->getControl()->setFrame(subFrame);
                    if (baseTree == 4) {
                        animators[2]->getControl()->setFrame(subFrame);
                        animators[3]->getControl()->setFrame(subFrame);
                        blenders[1]->weights[0] = weight0;
                        blenders[1]->weights[1] = weight1;
                        blenders[2]->weights[0] = weight2;
                        blenders[2]->weights[1] = weight3;
                    }
                }
                animators[1]->filter.setFilter(filterStart, filterEnd, true);
                if (blenders[1])
                    blenders[1]->filter.setFilter(filterStart, filterEnd, true);
                if (baseTree == 4) {
                    animators[2]->filter.setFilter(filterStart, filterEnd, true);
                    animators[3]->filter.setFilter(filterStart, filterEnd, true);
                    blenders[2]->filter.setFilter(filterStart, filterEnd, true);
                }
            } else {
                trace(AnimatorTreeTrace<int>::event);
            }
        }
    }

    if (transition > 0) {
        snapshot->CaptureFrame();
        blendRemaining = transition;
        blendDuration = transition;
    }
}

#define ANIMATOR_TREE_SOURCE "..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\AnimatorTree.cpp"
void AnimatorTreeSelector::createTrees(glitch::scene::ISceneNode* node, SceneAnimationSet* set, bool blend,
                                       bool snapShot)
{
    if (!trees[0])
        trees[0] = new (ANIMATOR_TREE_SOURCE, 81, 1) AnimatorTreeNodeSet(node, set, 0);
    if (blend) {
        if (!trees[2])
            trees[2] = new (ANIMATOR_TREE_SOURCE, 87, 1) BlenderSetSet(node, set, 0);
        if (!trees[4])
            trees[4] = new (ANIMATOR_TREE_SOURCE, 91, 1) BlenderSetNested(node, set, 0);
    }
    if (snapShot) {
        if (!trees[1])
            trees[1] = new (ANIMATOR_TREE_SOURCE, 98, 1) BlenderSetSnapShot(node, set, 0);
        if (blend) {
            if (!trees[3])
                trees[3] = new (ANIMATOR_TREE_SOURCE, 104, 1) BlenderSetSetSnapShot(node, set, 0);
            if (!trees[5])
                trees[5] = new (ANIMATOR_TREE_SOURCE, 108, 1) BlenderNestedSnapShot(node, set, 0);
        }
    }
}

// STLport vector<T*>::_M_insert_overflow for trivially copyable elements. Every
// caller appends one element at the end, so GCC specialises each into a local IPA
// clone, as retail does. The animator vector uses glitch's SAllocator, the filter
// vector the game's GameAllocator.
inline void* copyTrivial(const void* first, const void* last, void* result)
{
    unsigned int bytes = static_cast<const char*>(last) - static_cast<const char*>(first);
    if (__builtin_expect(bytes != 0, 0))
        return static_cast<char*>(memmove(result, first, bytes)) + bytes;
    return result;
}

template<class T> inline const T& maxOf(const T& a, const T& b)
{
    return a < b ? b : a;
}

static void insertAnimatorOverflow(PointerVector<AnimatorPointer>* vector, AnimatorPointer* position,
    const AnimatorPointer& value, unsigned int fillLength, bool atEnd)
{
    const unsigned int oldSize = vector->finish - vector->start;
    const unsigned int length = oldSize + maxOf(oldSize, fillLength);
    AnimatorPointer* newStart = static_cast<AnimatorPointer*>(GlitchAlloc(length * sizeof(AnimatorPointer), glitch::memory::EMH_DEFAULT));
    AnimatorPointer* newFinish = static_cast<AnimatorPointer*>(copyTrivial(vector->start, position, newStart));
    for (unsigned int n = fillLength; n > 0; --n, ++newFinish)
        *newFinish = value;
    if (!atEnd)
        newFinish = static_cast<AnimatorPointer*>(copyTrivial(position, vector->finish, newFinish));
    GlitchFree(vector->start);
    vector->start = newStart;
    vector->finish = newFinish;
    vector->endOfStorage = newStart + length;
}

static void insertFilterOverflow(PointerVector<FilterPointer>* vector, FilterPointer* position,
    const FilterPointer& value, unsigned int fillLength, bool atEnd)
{
    const unsigned int oldSize = vector->finish - vector->start;
    const unsigned int length = oldSize + maxOf(oldSize, fillLength);
    FilterPointer* newStart = static_cast<FilterPointer*>(CustomAlloc(length * sizeof(FilterPointer)));
    FilterPointer* newFinish = static_cast<FilterPointer*>(copyTrivial(vector->start, position, newStart));
    for (unsigned int n = fillLength; n > 0; --n, ++newFinish)
        *newFinish = value;
    if (!atEnd)
        newFinish = static_cast<FilterPointer*>(copyTrivial(position, vector->finish, newFinish));
    CustomFree(vector->start, 0);
    vector->start = newStart;
    vector->finish = newFinish;
    vector->endOfStorage = newStart + length;
}
