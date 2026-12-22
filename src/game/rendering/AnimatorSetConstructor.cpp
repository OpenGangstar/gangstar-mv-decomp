// Reconstructed from Miami retail assembly.
// CustomSceneNodeAnimatorSet constructors (C1 and C2). Only C2 is selected here; C1, a
// COMDAT copy in retail SceneAnimationSet.cpp, belongs to tu-scene-animation-set and is an
// uncredited extra in this unit. The class derives
// from glitch::collada::CSceneNodeAnimatorSet (+0) and
// CustomSceneNodeAnimatorFilter (+0x58). It reaches glitch::IReferenceCounted
// (+0x68 in the complete object) virtually. The VTT and vtable group
// offsets fix the shape of the intermediate glitch bases:
// - the VTT holds the IReferenceCounted vptr at index 9, so the
//   CSceneNodeAnimatorSet sub-VTT has 8 entries, giving a 4-level primary
//   chain;
// - the groups sit at +12, +164, +184 and +208.
// The intermediate base names are placeholders. Retail binds both
// constructors WEAK (header inline). The reference count lives in a
// non-polymorphic base so that C1 stores it before the IReferenceCounted
// vptr, as retail does.

namespace glitch {
struct SReferenceCount {
    SReferenceCount() : referenceCount(1) {}
    int referenceCount;
};

class IReferenceCounted : public SReferenceCount {
public:
    virtual ~IReferenceCounted();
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
    virtual void c0(); virtual void c1(); virtual void c2();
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
    unsigned char unknown8[88 - 8];
};
}
}

class CustomSceneNodeAnimatorFilter {
public:
    CustomSceneNodeAnimatorFilter() : first(0), second(0), enabled(false) {}
    virtual ~CustomSceneNodeAnimatorFilter();
    virtual void filter();
    int first;
    int second;
    bool enabled;
};

class CustomSceneNodeAnimatorSet : public glitch::collada::CSceneNodeAnimatorSet,
                                   public CustomSceneNodeAnimatorFilter {
public:
    CustomSceneNodeAnimatorSet(glitch::collada::CAnimationSet* animationSet);
    virtual ~CustomSceneNodeAnimatorSet();
};

__attribute__((weak)) CustomSceneNodeAnimatorSet::CustomSceneNodeAnimatorSet(glitch::collada::CAnimationSet* animationSet)
    : glitch::collada::CSceneNodeAnimatorSet(boost::intrusive_ptr<glitch::collada::CAnimationSet>(animationSet))
{
}
