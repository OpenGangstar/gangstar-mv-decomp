// Reconstructed from Miami retail assembly.
// Lock::Lock loads the lock's Collada scene by name with the default
// factory. It stops the first animator's controller from looping (slot 16
// of what animator slot 17 returns) and hides the "mesh" node's
// visibility level (slot 53, -2). It then keeps that node's material 0 and
// edits its render passes:
// - current technique: sets bit 31 of pass word 0;
// - technique 0 of the material's renderer: sets bits 24-27 of word 0 to
//   15 and its low byte to 17;
// - current technique: clears bit 23 of pass word 1.
// Each edit marks the pass dirty when a bit changed. The two technique-0
// edits go through a field setter whose change test compares the masked old
// word with the unmasked shifted value, as retail does. Last, it stores a new
// handle from the game's object at +32 (slot 3). The two pointer
// parameters past the name are unused, as in retail.
// boost::intrusive_ptr's CMaterial and CMaterialRenderer destructors are
// out-of-line weak functions in retail, so they are declared here only.
// Slot and field names are placeholders.

namespace glitch {
class IReferenceCounted {
public:
    bool drop() const;
};

namespace video {
class IVideoDriver;

struct SRenderPass {
    unsigned int state0;   // +0
    unsigned int state1;   // +4
    unsigned char unknown8[40];
    bool dirty;            // +48

    // Stores a field of state0 and marks the pass dirty when it changed.
    void setState0(unsigned int mask, int shift, unsigned int value)
    {
        const unsigned int old = state0;
        state0 = (old & ~mask) | ((value << shift) & mask);
        if ((old & mask) != (value << shift))
            dirty = true;
    }
};

struct STechnique {
    int unknown0;
    int unknown4;
    SRenderPass* passes;   // +8
};

struct CMaterialRenderer {
    int referenceCount;          // +0
    unsigned char unknown4[20];
    STechnique* techniques;      // +24
};

class CMaterial {
public:
    unsigned char getTechnique() const;

    int referenceCount;          // +0
    CMaterialRenderer* renderer; // +4
};

inline void intrusive_ptr_add_ref(CMaterial* material) { ++material->referenceCount; }
inline void intrusive_ptr_add_ref(CMaterialRenderer* renderer) { ++renderer->referenceCount; }
}

inline void intrusive_ptr_release(const IReferenceCounted* object) { object->drop(); }
}

namespace boost {
using glitch::video::intrusive_ptr_add_ref;
using glitch::intrusive_ptr_release;

template <class T>
class intrusive_ptr {
public:
    intrusive_ptr() : px(0) {}
    intrusive_ptr(T* p) : px(p)
    {
        if (px != 0)
            intrusive_ptr_add_ref(px);
    }
    intrusive_ptr(const intrusive_ptr& other) : px(other.px)
    {
        if (px != 0)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr();
    intrusive_ptr& operator=(const intrusive_ptr& other)
    {
        intrusive_ptr(other).swap(*this);
        return *this;
    }
    void swap(intrusive_ptr& other)
    {
        T* tmp = px;
        px = other.px;
        other.px = tmp;
    }
    T* operator->() const { return px; }
    T* get() const { return px; }
private:
    T* px;
};
}

namespace glitch { namespace scene {
class IMaterialSource : public IReferenceCounted {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual void slot4();
    virtual void slot5();
    virtual boost::intrusive_ptr<video::CMaterial> getMaterial(unsigned int index);
};
} }

namespace boost {
template <>
class intrusive_ptr<glitch::scene::IMaterialSource> {
public:
    ~intrusive_ptr()
    {
        if (px != 0)
            intrusive_ptr_release(px);
    }
    glitch::scene::IMaterialSource* operator->() const { return px; }
private:
    glitch::scene::IMaterialSource* px;
};
}

namespace std {
struct ListNodeBase { ListNodeBase* next; ListNodeBase* previous; };
template <class T> class list {
    struct Node : ListNodeBase { T value; };
    ListNodeBase sentinel;
public:
    const T& front() const { return static_cast<Node*>(sentinel.next)->value; }
};
}

namespace glitch { namespace scene {
class IAnimationController {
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
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void setLooping(bool loop);
};

class ISceneNodeAnimator {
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
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual IAnimationController* getController();
};

class ISceneNode {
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
    virtual void slot10();
    virtual void slot11();
    virtual void slot12();
    virtual void slot13();
    virtual void slot14();
    virtual void slot15();
    virtual void slot16();
    virtual void slot17();
    virtual void slot18();
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual void slot23();
    virtual void slot24();
    virtual void slot25();
    virtual void slot26();
    virtual void slot27();
    virtual void slot28();
    virtual void slot29();
    virtual void slot30();
    virtual void slot31();
    virtual void slot32();
    virtual void slot33();
    virtual void slot34();
    virtual void slot35();
    virtual void slot36();
    virtual void slot37();
    virtual void slot38();
    virtual void slot39();
    virtual void slot40();
    virtual void slot41();
    virtual void slot42();
    virtual void slot43();
    virtual void slot44();
    virtual void slot45();
    virtual void slot46();
    virtual void slot47();
    virtual void slot48();
    virtual void slot49();
    virtual void slot50();
    virtual void slot51();
    virtual void slot52();
    virtual void setVisibilityLevel(int level);
    virtual void slot54();
    virtual void slot55();
    virtual void slot56();
    virtual void slot57();
    virtual void slot58();
    virtual void slot59();
    virtual void slot60();
    virtual void slot61();
    virtual boost::intrusive_ptr<IMaterialSource> getMaterialSource();
    const std::list<ISceneNodeAnimator*>& getAnimators() const;
};
} }

namespace glitch { namespace collada {
class CColladaFactory {
public:
    virtual ~CColladaFactory();
};

class CColladaDatabase {
public:
    static scene::ISceneNode* constructScene(video::IVideoDriver* driver, const char* name,
                                             CColladaFactory* factory);
    static CColladaFactory DefaultFactory;
};
} }

class GS3DStuff {
public:
    static glitch::scene::ISceneNode* FindNodeByName(glitch::scene::ISceneNode* root, const char* name);
};

class HandleSource {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual int newHandle();
};

struct GameView {
    unsigned char unknown0[16];
    glitch::video::IVideoDriver* driver;   // +16
    unsigned char unknown14[12];
    HandleSource* handles;                 // +32
};

class Application {
public:
    static Application* GetInstance();
    unsigned char unknown0[0x179bc];
    GameView* game;   // +0x179bc
};

class Lock {
public:
    Lock(const char* name, glitch::scene::ISceneNode* parent, bool visible);

    int handle;                                        // +0
    int unknown4;                                      // +4
    glitch::scene::ISceneNode* scene;                  // +8
    boost::intrusive_ptr<glitch::video::CMaterial> material;   // +12
};

Lock::Lock(const char* name, glitch::scene::ISceneNode*, bool)
    : unknown4(0)
{
    GameView* game = Application::GetInstance()->game;
    scene = glitch::collada::CColladaDatabase::constructScene(
        game->driver, name, &glitch::collada::CColladaDatabase::DefaultFactory);
    scene->getAnimators().front()->getController()->setLooping(false);
    glitch::scene::ISceneNode* mesh = GS3DStuff::FindNodeByName(scene, "mesh");
    mesh->setVisibilityLevel(-2);
    material = mesh->getMaterialSource()->getMaterial(0);

    boost::intrusive_ptr<glitch::video::CMaterialRenderer> renderer(material->renderer);

    unsigned char technique = material->getTechnique();
    glitch::video::SRenderPass* pass = material->renderer->techniques[technique].passes;
    unsigned int state = pass->state0;
    pass->state0 = state | 0x80000000u;
    if (!(state & 0x80000000u))
        pass->dirty = true;

    renderer->techniques[0].passes->setState0(0x0f000000u, 24, 15);
    renderer->techniques[0].passes->setState0(0xffu, 0, 17);

    technique = material->getTechnique();
    pass = material->renderer->techniques[technique].passes;
    state = pass->state1;
    pass->state1 = state & ~0x00800000u;
    if (state & 0x00800000u)
        pass->dirty = true;

    handle = game->handles->newHandle();
}
