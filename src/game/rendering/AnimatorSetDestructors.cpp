// Reconstructed from Miami retail assembly.
// CustomSceneNodeAnimatorSet's destructor is header inline in retail: weak
// D1/D0, the _ZThn88_ (filter base) and _ZThn4_ thunks and the virtual-base
// _ZTv0_n12_ thunks, and no D2. The class model is the one in
// AnimatorSetConstructor.cpp, with inline destructors for
// IReferenceCounted and CustomSceneNodeAnimatorFilter, whose vtable stores
// retail inlines. The destructor is marked used so the unit emits it
// without the class vtable (whose key function lives elsewhere); the D2
// this also emits is discarded.

namespace glitch {
struct SReferenceCount {
    SReferenceCount() : referenceCount(1) {}
    int referenceCount;
};

class IReferenceCounted : public SReferenceCount {
public:
    virtual ~IReferenceCounted() {}
    virtual void onDelete() {}
    void drop() const;
};

namespace collada {
class CAnimationSet : public IReferenceCounted {};

}
}
namespace boost {
inline void intrusive_ptr_add_ref(glitch::collada::CAnimationSet* p) { ++p->referenceCount; }
inline void intrusive_ptr_release(glitch::collada::CAnimationSet* p) { p->drop(); }
template <class T>
class intrusive_ptr {
public:
    intrusive_ptr(T* p) : px(p) { if (px) intrusive_ptr_add_ref(px); }
    ~intrusive_ptr() { if (px) intrusive_ptr_release(px); }
private:
    T* px;
};
}
namespace glitch {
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
    CSceneNodeAnimatorSet(const boost::intrusive_ptr<CAnimationSet>& animationSet);
    ~CSceneNodeAnimatorSet();
    unsigned char unknown8[88 - 8];
};
}
}

class CustomSceneNodeAnimatorFilter {
public:
    CustomSceneNodeAnimatorFilter() : first(0), second(0), enabled(false) {}
    virtual ~CustomSceneNodeAnimatorFilter() {}
    int first;
    int second;
    bool enabled;
};

class CustomSceneNodeAnimatorSet : public glitch::collada::CSceneNodeAnimatorSet,
                                   public CustomSceneNodeAnimatorFilter {
public:
    CustomSceneNodeAnimatorSet(glitch::collada::CAnimationSet* animationSet);
    virtual void v34();   // key function, defined elsewhere
    virtual __attribute__((used)) ~CustomSceneNodeAnimatorSet() {}
};

