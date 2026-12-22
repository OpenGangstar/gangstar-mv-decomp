// Reconstructed from Miami retail assembly.
// Partial Miami ABI view only; the explicit instantiations emit the three
// getAnimator bodies.

class CustomSceneNodeAnimatorSet;
class CustomSceneNodeAnimatorBlender;
class CustomSceneNodeAnimatorSnapShot;

template<class T> class TypedAnimatorTreeNode {
public:
    T* getAnimator();

private:
    const void* vtable;
    T* animator; // +4
};

template<class T> T* TypedAnimatorTreeNode<T>::getAnimator()
{
    return animator;
}

template class TypedAnimatorTreeNode<CustomSceneNodeAnimatorSet>;
template class TypedAnimatorTreeNode<CustomSceneNodeAnimatorBlender>;
template class TypedAnimatorTreeNode<CustomSceneNodeAnimatorSnapShot>;
