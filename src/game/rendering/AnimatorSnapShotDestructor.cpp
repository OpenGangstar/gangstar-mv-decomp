// Reconstructed from Miami retail assembly.
// CustomSceneNodeAnimatorSnapShot destructors (D2, D1, D0 and their
// thunks). SnapShot derives from CustomSceneNodeAnimatorSet. It adds two
// delete[]-owned buffers at +0x68 and +0x6c. IReferenceCounted is the
// virtual base at +0x70. Retail vtable sizes (220 bytes for SnapShot and
// AnimatorSet) fix the group shapes:
// - primary: 36 entries;
// - +4 base: virtual destructor plus 1 more;
// - CustomSceneNodeAnimatorFilter: virtual destructor only (weak, 16-byte
//   vtable);
// - IReferenceCounted: destructor and onDelete (weak, 20-byte vtable).
// The inline Filter and IReferenceCounted destructors emit those weak
// vtables and functions here, as retail does. The intermediate glitch base
// names and the overridden slots used as key functions are placeholders.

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
    virtual void v2();
    virtual ~CustomSceneNodeAnimatorSet() {}
};

class CustomSceneNodeAnimatorSnapShot : public CustomSceneNodeAnimatorSet {
public:
    virtual void v3();
    virtual ~CustomSceneNodeAnimatorSnapShot();

    float* startValues;   // +0x68
    float* endValues;     // +0x6c
};

CustomSceneNodeAnimatorSnapShot::~CustomSceneNodeAnimatorSnapShot()
{
    delete[] startValues;
    startValues = 0;
    delete[] endValues;
    endValues = 0;
}
