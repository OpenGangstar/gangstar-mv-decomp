// AnimatorTree.cpp translation unit (Miami file symbol #13408).
// Reconstructed from Miami retail assembly (no WCH counterpart).
//
// AnimatorTreeSelector owns six animator trees. Each tree is a nested
// AnimatorTreeNode object; selectTree reads it as a flat table of
// (id, animator) pairs and rebinds the animator, blender, mixer and snapshot
// slots from it. The tree node classes are header templates (WEAK in retail).
// Partial Miami ABI views only; slot and field names are provisional.

extern "C" float fabsf(float value);

void operator delete(void* pointer) throw();

namespace glitch {
// Non-polymorphic view: the node destructors reach it through the animator's
// virtual-base offset at vptr[-3].
class IReferenceCounted {
public:
    void drop() const;

private:
    int referenceCount;
};

namespace scene {
class ISceneNode;
}
} // namespace glitch

class AnimationManager {
public:
    static bool isSynchronizable(int animation, int other);
};

class CustomSceneNodeAnimatorFilter {
public:
    void setFilter(int start, int end, bool enabled);
};

// Only slot 10 (+40) is used here: it binds the animator set to its scene node.
class CustomSceneNodeAnimatorSet : public virtual glitch::IReferenceCounted {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual void slot6();
    virtual void slot7();
    virtual void slot8();
    virtual void slot9();
    virtual void bindSceneNode(glitch::scene::ISceneNode* node); // slot 10 (+40)
};

class CustomSceneNodeAnimatorSnapShot : public virtual glitch::IReferenceCounted {
public:
    virtual void animateNode();

    void GetBufferFrom(CustomSceneNodeAnimatorSnapShot* other);
};

class CustomSceneNodeAnimatorBlender : public virtual glitch::IReferenceCounted {
public:
    virtual void animateNode();
};

class SceneAnimationSet {
public:
    CustomSceneNodeAnimatorSet* createSceneNodeAnimatorSet();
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
    unsigned char unknown59[92 - 89];
    int filterStart;                            // +92
    int filterEnd;                              // +96
    bool filterEnabled;                         // +100
};

class Blender {
public:
    unsigned char unknown00[52];
    float* weights;                             // +52
    unsigned char unknown38[112 - 56];
    CustomSceneNodeAnimatorFilter filter;       // +112
    unsigned char unknown71[116 - 113];
    int filterStart;                            // +116
    int filterEnd;                              // +120
    bool filterEnabled;                         // +124
};

class AnimatorTreeNode {
public:
    virtual ~AnimatorTreeNode() {}
    virtual void* getAnimator() = 0;
};

template<class T> class TypedAnimatorTreeNode : public AnimatorTreeNode {
public:
    TypedAnimatorTreeNode() {}
    virtual ~TypedAnimatorTreeNode() { animator->drop(); }
    virtual void* getAnimator() { return animator; }

protected:
    T* animator; // +4, owning reference
};

class AnimatorTreeNodeSet : public TypedAnimatorTreeNode<CustomSceneNodeAnimatorSet> {
public:
    // Retail keeps this inline constructor as a WEAK copy here. Its callers
    // (createTrees and the blender constructors) are not matched, so `used`
    // emits it and the unit lists it in kept_weak.
    __attribute__((used)) AnimatorTreeNodeSet(glitch::scene::ISceneNode* node, SceneAnimationSet* set, int)
    {
        animator = set->createSceneNodeAnimatorSet();
        animator->bindSceneNode(node);
    }
    virtual ~AnimatorTreeNodeSet() {}
};

class AnimatorTreeNodeSnapShot : public TypedAnimatorTreeNode<CustomSceneNodeAnimatorSnapShot> {
public:
    virtual ~AnimatorTreeNodeSnapShot() {}
};

// A TypedAnimatorTreeNode over a CustomSceneNodeAnimatorBlender that owns its
// two child nodes by value (first at +8, second after it). Each destructor
// destroys the second child, then the first, then the base node. Set and
// snapshot children inline; nested blender children call their own D1 (the
// blender destructor is never inlined).
template<class A, class B> class AnimatorTreeNodeBlender : public TypedAnimatorTreeNode<CustomSceneNodeAnimatorBlender> {
public:
    virtual ~AnimatorTreeNodeBlender() __attribute__((noinline)) {}

private:
    A first;  // +8
    B second; // +8 + sizeof(A)
};

typedef AnimatorTreeNodeBlender<AnimatorTreeNodeSet, AnimatorTreeNodeSet> BlenderSetSet;
typedef AnimatorTreeNodeBlender<BlenderSetSet, AnimatorTreeNodeSet> BlenderSetSetSet;
typedef AnimatorTreeNodeBlender<AnimatorTreeNodeSet, BlenderSetSetSet> BlenderSetNested;

// The blender constructors are not matched yet; these explicit instantiations
// emit the blender destructors and vtables.
template class AnimatorTreeNodeBlender<AnimatorTreeNodeSet, AnimatorTreeNodeSet>;
template class AnimatorTreeNodeBlender<AnimatorTreeNodeSet, AnimatorTreeNodeSnapShot>;
template class AnimatorTreeNodeBlender<BlenderSetSet, AnimatorTreeNodeSnapShot>;
template class AnimatorTreeNodeBlender<BlenderSetSet, AnimatorTreeNodeSet>;
template class AnimatorTreeNodeBlender<AnimatorTreeNodeSet, BlenderSetSetSet>;
template class AnimatorTreeNodeBlender<BlenderSetNested, AnimatorTreeNodeSnapShot>;

// selectTree's view of a tree: (id, animator) pairs laid over the nested nodes.
struct TreeNode {
    int id;
    void* node;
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
    void setBlend9Weights(int base, float x, float y);
    void setBlend2Weights(int clip, float x, float y);
    void selectTree(bool sub, bool keepState);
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
            animators[i]->filter.setFilter(old->filterStart, old->filterEnd, old->filterEnabled);
        }
    }
    for (int i = 0; i < 4; i++) {
        Blender* old = oldBlenders[i];
        if (old && blenders[i]) {
            blenders[i]->weights[0] = old->weights[0];
            blenders[i]->weights[1] = old->weights[1];
            blenders[i]->filter.setFilter(old->filterStart, old->filterEnd, old->filterEnabled);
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
