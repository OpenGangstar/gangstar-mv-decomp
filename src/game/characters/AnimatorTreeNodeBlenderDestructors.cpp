// AnimatorTreeNodeBlender<A, B> destructors (D1, D0) for the nested blender trees.
// Reconstructed from Miami retail assembly. AnimatorTreeNodeBlender is a header template
// (WEAK in retail): a TypedAnimatorTreeNode over a CustomSceneNodeAnimatorBlender that owns
// its two child nodes by value (first at +8, second after it). Each destructor destroys the
// second child, then the first, then the base node. Set and snapshot children inline; nested
// blender children call their own D1 (the blender destructor is never inlined).
// The explicit instantiations emit the selected destructors. Retail has no D2 bodies, so they are
// discarded. The vtables, the TypedAnimatorTreeNode<Blender> members and
// the AnimatorTreeNode destructors are uncredited extra definitions.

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

class CustomSceneNodeAnimatorSet : public virtual glitch::IReferenceCounted {
public:
    virtual void animateNode();
};

class CustomSceneNodeAnimatorSnapShot : public virtual glitch::IReferenceCounted {
public:
    virtual void animateNode();
};

class CustomSceneNodeAnimatorBlender : public virtual glitch::IReferenceCounted {
public:
    virtual void animateNode();
};

void operator delete(void* pointer) throw();

class AnimatorTreeNode {
public:
    virtual ~AnimatorTreeNode() {}
    virtual void* getAnimator() = 0;
};

template<class T> class TypedAnimatorTreeNode : public AnimatorTreeNode {
public:
    virtual ~TypedAnimatorTreeNode() { animator->drop(); }
    virtual void* getAnimator() { return animator; }

protected:
    T* animator; // +4, owning reference
};

class AnimatorTreeNodeSet : public TypedAnimatorTreeNode<CustomSceneNodeAnimatorSet> {
public:
    virtual ~AnimatorTreeNodeSet() {}
};

class AnimatorTreeNodeSnapShot : public TypedAnimatorTreeNode<CustomSceneNodeAnimatorSnapShot> {
public:
    virtual ~AnimatorTreeNodeSnapShot() {}
};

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

template class AnimatorTreeNodeBlender<AnimatorTreeNodeSet, AnimatorTreeNodeSet>;
template class AnimatorTreeNodeBlender<AnimatorTreeNodeSet, AnimatorTreeNodeSnapShot>;
template class AnimatorTreeNodeBlender<BlenderSetSet, AnimatorTreeNodeSnapShot>;
template class AnimatorTreeNodeBlender<BlenderSetSet, AnimatorTreeNodeSet>;
template class AnimatorTreeNodeBlender<AnimatorTreeNodeSet, BlenderSetSetSet>;
template class AnimatorTreeNodeBlender<BlenderSetNested, AnimatorTreeNodeSnapShot>;
