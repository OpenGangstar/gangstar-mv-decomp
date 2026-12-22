// Reconstructed from Miami retail assembly.
// CustomSceneNodeAnimatorSnapShot constructors (C1, C2). They construct the
// CustomSceneNodeAnimatorSet base (its weak C2, through the VTT) and clear
// the two value buffers (+0x68, +0x6c). C1 also constructs the virtual
// IReferenceCounted base (+0x70, reference count 1). The class model is the
// one in AnimatorSnapShotDestructor.cpp.

namespace glitch {
struct SReferenceCount {
    SReferenceCount() : referenceCount(1) {}
    int referenceCount;
};

class IReferenceCounted : public SReferenceCount {
public:
    virtual ~IReferenceCounted() {}
    virtual void onDelete() {}
};

namespace collada {
class CAnimationSet;

class ISceneNodeAnimator : public virtual IReferenceCounted {
public:
    virtual ~ISceneNodeAnimator();
    virtual void v2();  virtual void v3();  virtual void v4();  virtual void v5();
    virtual void v6();  virtual void v7();  virtual void v8();  virtual void v9();
    virtual void v10(); virtual void v11(); virtual void v12(); virtual void v13();
    virtual void v14(); virtual void v15(); virtual void v16(); virtual void v17();
    virtual void v18(); virtual void v19(); virtual void v20(); virtual void v21();
    virtual void v22(); virtual void v23(); virtual void v24(); virtual void v25();
    virtual void v26(); virtual void v27(); virtual void v28(); virtual void v29();
    virtual void v30(); virtual void v31(); virtual void v32(); virtual void v33();
    virtual void v34(); virtual void v35();
};

class IAnimationCallbackOwner {
public:
    virtual ~IAnimationCallbackOwner();
    virtual void c0();
};

class CSceneNodeAnimatorBase : public ISceneNodeAnimator, public IAnimationCallbackOwner {
public:
    ~CSceneNodeAnimatorBase();
};

class CSceneNodeAnimatorSnapShotBase : public CSceneNodeAnimatorBase {
public:
    ~CSceneNodeAnimatorSnapShotBase();
};

class CSceneNodeAnimatorSet : public CSceneNodeAnimatorSnapShotBase {
public:
    ~CSceneNodeAnimatorSet();
    unsigned char unknown8[88 - 8];
};
}
}

class CustomSceneNodeAnimatorFilter {
public:
    virtual ~CustomSceneNodeAnimatorFilter() {}
    int first;
    int second;
    bool enabled;
};

class CustomSceneNodeAnimatorSet : public glitch::collada::CSceneNodeAnimatorSet,
                                   public CustomSceneNodeAnimatorFilter {
public:
    CustomSceneNodeAnimatorSet(glitch::collada::CAnimationSet* animationSet);
    virtual void v2();
    virtual ~CustomSceneNodeAnimatorSet() {}
};

class CustomSceneNodeAnimatorSnapShot : public CustomSceneNodeAnimatorSet {
public:
    CustomSceneNodeAnimatorSnapShot(glitch::collada::CAnimationSet* animationSet);
    virtual void v3();
    virtual ~CustomSceneNodeAnimatorSnapShot();

    float* startValues;   // +0x68
    float* endValues;     // +0x6c
};

CustomSceneNodeAnimatorSnapShot::CustomSceneNodeAnimatorSnapShot(glitch::collada::CAnimationSet* animationSet)
    : CustomSceneNodeAnimatorSet(animationSet), startValues(0), endValues(0)
{
}
