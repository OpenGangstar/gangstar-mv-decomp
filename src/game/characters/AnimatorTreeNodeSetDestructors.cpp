// TypedAnimatorTreeNode<CustomSceneNodeAnimatorSet> and AnimatorTreeNodeSet destructors (D1, D0),
// and the AnimatorTreeNodeSet constructor (C1).
// Reconstructed from Miami retail assembly, following the hud worker's
// AnimatorTreeNodeSnapShotDestructors.cpp for the snapshot instantiation. All of these are inline
// header members (WEAK in retail). The `used` constructor and destructor emit
// them. The D2 and C2 bodies, which retail lacks, are discarded, and the vtables, the getAnimator body
// and the AnimatorTreeNode destructors are uncredited extra definitions.

namespace glitch {
// Non-polymorphic view: the destructors reach it through the animator's
// virtual-base offset at vptr[-3].
class IReferenceCounted {
public:
    void drop() const;

private:
    int referenceCount;
};
} // namespace glitch

namespace glitch {
namespace scene {
class ISceneNode;
}
} // namespace glitch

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

class SceneAnimationSet {
public:
    CustomSceneNodeAnimatorSet* createSceneNodeAnimatorSet();
};

void operator delete(void* pointer) throw();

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
    __attribute__((used)) AnimatorTreeNodeSet(glitch::scene::ISceneNode* node, SceneAnimationSet* set, int)
    {
        animator = set->createSceneNodeAnimatorSet();
        animator->bindSceneNode(node);
    }
    virtual ~AnimatorTreeNodeSet() __attribute__((used)) {}
};
