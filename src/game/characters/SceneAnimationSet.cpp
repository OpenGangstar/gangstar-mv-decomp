// SceneAnimationSet.cpp: one source for the retail translation unit SceneAnimationSet.cpp
// (STT_FILE #13553, Game/Gangstar), verified in per-TU mode (miami_tu_v1). It merges the
// former units SceneAnimationSet.cpp, SceneAnimationSetBuffers.cpp and the
// CustomSceneNodeAnimatorSet complete-object constructor of AnimatorSetConstructor.cpp on
// one class view.
//
// Reconstructed from Miami retail assembly. CAnimationSet slot names are placeholders at the
// retail byte offsets 0x2c and 0x38. The four 12-byte buffers at +8 are glitch-allocated
// byte vectors (std::vector with a glitch allocator); reserve/resize are the shared
// out-of-line instantiations.
//
// CustomSceneNodeAnimatorSet derives from glitch::collada::CSceneNodeAnimatorSet (+0) and
// CustomSceneNodeAnimatorFilter (+0x58) and reaches glitch::IReferenceCounted (+0x68 in the
// complete object) virtually. The VTT and vtable group offsets fix the shape of the
// intermediate glitch bases:
// - the VTT holds the IReferenceCounted vptr at index 9, so the CSceneNodeAnimatorSet
//   sub-VTT has 8 entries, giving a 4-level primary chain;
// - the groups sit at +12, +164, +184 and +208.
// The intermediate base names are placeholders. Its constructor is header inline (retail
// WEAK); createSceneNodeAnimatorSet emits the complete-object (C1) copy here. The
// reference count lives in a non-polymorphic base so that C1 stores it before the
// IReferenceCounted vptr, as retail does.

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

void* CustomAlloc(unsigned int size, const char* filename, int line, int category);
void GlitchFree(void* pointer);

inline void* operator new(unsigned int size, const char* filename, int line, int category)
{
    return CustomAlloc(size, filename, line, category);
}

// Retail line numbers are passed explicitly; this file does not keep the
// original line layout.
#define SCENE_NEW(line) new("..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\SceneAnimationSet.cpp", (line), 1)

namespace glitch {
struct SReferenceCount {
    SReferenceCount() : referenceCount(1) {}
    int referenceCount;
};

class IReferenceCounted : public SReferenceCount {
public:
    virtual ~IReferenceCounted();
    bool drop() const;
};

namespace memory {
enum E_MEMORY_HINT { EMH_DEFAULT = 0 };
}
namespace core {
template<class T, memory::E_MEMORY_HINT Hint = memory::EMH_DEFAULT> class SAllocator {
};
}
} // namespace glitch

namespace std {
template<class T, class Allocator> class vector {
public:
    vector() : start(0), finish(0), endOfStorage(0) {}
    ~vector()
    {
        if (start)
            GlitchFree(start);
    }
    bool empty() const { return finish == start; }
    unsigned int size() const { return finish - start; }
    void reserve(unsigned int count);
    void resize(unsigned int count, const T& value = T());

private:
    T* start;
    T* finish;
    T* endOfStorage;
};
}

typedef std::vector<unsigned char, glitch::core::SAllocator<unsigned char> > BlendingBuffer;

namespace glitch {
namespace collada {
class CColladaFactory {
public:
    virtual ~CColladaFactory();
};

class CColladaDatabase {
public:
    CColladaDatabase(const char* file, CColladaFactory* factory);
    ~CColladaDatabase();

    static CColladaFactory DefaultFactory;

private:
    unsigned char unobserved[8];
};

class CAnimationSet : public IReferenceCounted {
public:
    CAnimationSet()
        : unknown08(0), unknown0c(0), unknown10(0), unknown14(0), unknown18(0),
          unknown1c(0), unknown20(0), unknown24(0), unknown28(0), unknown2c(0),
          unknown30(0), unknown34(0), unknown38(0), unknown40(0), unknown44(0),
          unknown48(0), unknown4c(0), unknown50(0), unknown54(0), unknown58(0),
          unknown5c(0), unknown60(0), unknown64(0)
    {
    }
    virtual ~CAnimationSet();
    virtual void slot2(); virtual void slot3(); virtual void slot4();
    virtual void slot5(); virtual void slot6(); virtual void slot7();
    virtual void slot8(); virtual void slot9(); virtual void slot10();
    virtual void addDatabase(CColladaDatabase* database);   // +0x2c
    virtual void slot12(); virtual void slot13();
    virtual void finalize();                                 // +0x38

private:
    int unknown08, unknown0c, unknown10, unknown14, unknown18, unknown1c;
    int unknown20, unknown24, unknown28, unknown2c, unknown30, unknown34;
    int unknown38, unknown3c, unknown40, unknown44, unknown48, unknown4c;
    int unknown50, unknown54, unknown58, unknown5c, unknown60, unknown64;
};


class CSceneNodeAnimatorBlender;
struct CSceneNodeAnimatorBlenderDispatch {
    void* unknown0[30];
    unsigned int (*getBlendingBufferSize)(CSceneNodeAnimatorBlender*); // +120
};
class CSceneNodeAnimatorBlender {
public:
    const CSceneNodeAnimatorBlenderDispatch* dispatch;
    unsigned char unknown4[0x28 - 0x4];
    std::vector<void*, core::SAllocator<void*> > animators; // +40
};
} // namespace collada
} // namespace glitch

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
    explicit CustomSceneNodeAnimatorSet(glitch::collada::CAnimationSet* animationSet)
        : glitch::collada::CSceneNodeAnimatorSet(boost::intrusive_ptr<glitch::collada::CAnimationSet>(animationSet))
    {
    }
    virtual ~CustomSceneNodeAnimatorSet();
};

class CustomSceneNodeAnimatorSnapShot {
public:
    explicit CustomSceneNodeAnimatorSnapShot(glitch::collada::CAnimationSet* set);

private:
    unsigned char unobserved[0x78];
};

class SceneAnimationSet {
public:
    explicit SceneAnimationSet(int database);
    virtual ~SceneAnimationSet();

    CustomSceneNodeAnimatorSnapShot* createSceneNodeAnimatorSnapShot();
    CustomSceneNodeAnimatorSet* createSceneNodeAnimatorSet();

    static glitch::collada::CColladaDatabase* getColladaDatabase(int index, const char* file);
    static void destroyColladaDatabase();
    BlendingBuffer& getBlendingBuffer(int index, glitch::collada::CSceneNodeAnimatorBlender* blender);

    static glitch::collada::CColladaDatabase* s_colladaDatabase[2];

private:
    glitch::collada::CAnimationSet* animationSet;   // +0x4
    BlendingBuffer buffers[4];                      // +0x8
};

glitch::collada::CColladaDatabase* SceneAnimationSet::s_colladaDatabase[2];

SceneAnimationSet::SceneAnimationSet(int database)
    : animationSet(SCENE_NEW(27) glitch::collada::CAnimationSet())
{
    animationSet->addDatabase(s_colladaDatabase[database]);
    animationSet->finalize();
}

SceneAnimationSet::~SceneAnimationSet()
{
    if (animationSet)
        animationSet->drop();
}

CustomSceneNodeAnimatorSnapShot* SceneAnimationSet::createSceneNodeAnimatorSnapShot()
{
    return SCENE_NEW(52) CustomSceneNodeAnimatorSnapShot(animationSet);
}

CustomSceneNodeAnimatorSet* SceneAnimationSet::createSceneNodeAnimatorSet()
{
    return SCENE_NEW(46) CustomSceneNodeAnimatorSet(animationSet);
}

glitch::collada::CColladaDatabase* SceneAnimationSet::getColladaDatabase(int index, const char* file)
{
    if (!s_colladaDatabase[index])
        s_colladaDatabase[index] = SCENE_NEW(13) glitch::collada::CColladaDatabase(
            file, &glitch::collada::CColladaDatabase::DefaultFactory);
    return s_colladaDatabase[index];
}

BlendingBuffer& SceneAnimationSet::getBlendingBuffer(int index,
    glitch::collada::CSceneNodeAnimatorBlender* blender)
{
    BlendingBuffer& buffer = buffers[index];
    if (buffer.empty()) {
        unsigned int size = blender->animators.size()
            * blender->dispatch->getBlendingBufferSize(blender);
        buffer.reserve(size);
        buffer.resize(size, 0);
    }
    return buffer;
}

void SceneAnimationSet::destroyColladaDatabase()
{
    for (int i = 0; i < 2; ++i) {
        delete s_colladaDatabase[i];
        s_colladaDatabase[i] = 0;
    }
}
