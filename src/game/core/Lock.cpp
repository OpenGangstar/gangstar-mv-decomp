// Reconstructed from Miami retail assembly.
// Lock.cpp translation unit (retail file symbol index 12560): the lock-on
// marker singleton.
// setTarget adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/core/Lock.cpp:91. See src/game/world/WCH-LICENSE.txt.
// getInstance, clean and setColor are from misc-2's units.
// Lock::Lock loads the lock's Collada scene by name with the default
// factory. It stops the first animator's controller from looping and hides
// the "mesh" node's visibility level (-2). It then keeps that node's
// material 0 and edits its render passes:
// - current technique: sets bit 31 of pass word 0;
// - technique 0 of the material's renderer: sets bits 24-27 of word 0 to
//   15 and its low byte to 17;
// - current technique: clears bit 23 of pass word 1.
// Each edit marks the pass dirty when a bit changed. The two technique-0
// edits go through a field setter whose change test compares the masked old
// word with the unmasked shifted value, as retail does. Last, it starts the
// blink timer. The two pointer parameters past the name are unused, as in
// retail. boost::intrusive_ptr's CMaterial and CMaterialRenderer destructors
// are out-of-line weak functions in retail, so they are declared here only.
// setTarget attaches the billboard to the vehicle scene node or to the
// character's own attachment node, then restarts the blink timer; clearing
// the target detaches the billboard from its parent. setColor tints the
// marker: white when locked, otherwise fading from red to green with the
// target's remaining value; it is translucent while the player's lock
// assist is off.
// update drops dead targets and any target during a cinematic, blinks the
// marker on a one-second cycle and hides it while the player is in a vehicle.
// Partial Miami ABI views; slot and field names are placeholders.

void* CustomAlloc(unsigned int size, const char* file, int line, int hint);

inline void* operator new(unsigned int size, const char* file, int line)
{
    return CustomAlloc(size, file, line, 1);
}

namespace boost {
template <bool B, class T = void>
struct enable_if_c {
    typedef T type;
};

template <class Cond, class T = void>
struct enable_if : public enable_if_c<Cond::value, T> {
};
}

namespace glitch {
namespace core {
template <class T> struct vector3d {
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    T X, Y, Z;
};
}

class IReferenceCounted {
public:
    virtual ~IReferenceCounted();
    void grab() const { ++referenceCounter; }
    bool drop() const;

    mutable int referenceCounter;   // +0x04
};

template <class T>
class ISharedMemoryBlockHeader;

namespace video {
class IVideoDriver;

enum E_SHADER_PARAMETER_TYPE {
    ESPT_COLOR = 6
};

class SColor {
public:
    SColor(unsigned char r, unsigned char g, unsigned char b, unsigned char a)
    {
        color[0] = r;
        color[1] = g;
        color[2] = b;
        color[3] = a;
    }

    unsigned char color[4];
};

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
    unsigned short getParameterID(E_SHADER_PARAMETER_TYPE type, unsigned short index) const;

    int referenceCount;          // +0
    unsigned char unknown4[20];
    STechnique* techniques;      // +24
};

class CMaterial;

namespace detail {
template <class T>
struct SIsValidSetMaterialParamaterOverload {
    static const bool value = true;
};

template <class Material, class Header>
class IMaterialParameters {
public:
    template <class T>
    typename boost::enable_if<SIsValidSetMaterialParamaterOverload<T>, bool>::type
    setParameter(unsigned short id, unsigned int index, const T& value);
};
}

class CMaterial
    : public detail::IMaterialParameters<CMaterial, ISharedMemoryBlockHeader<CMaterial> > {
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

// Shared header static; its dynamic initialisation is the TU's static initializer.
namespace glitch {
namespace ps {
static const core::vector3d<float> vHalf(0.5f, 0.5f, 0.5f);
}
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

class ISceneNode : public virtual IReferenceCounted {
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
    virtual void setVisible(bool visible);              // +0x48
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual void addChild(ISceneNode* child);           // +0x5c
    virtual void slot24();
    virtual void slot25();
    virtual void remove();                              // +0x68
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
    virtual void setScale(const core::vector3d<float>& scale);      // +0x94
    virtual void slot38();
    virtual void slot39();
    virtual void slot40();
    virtual void setPosition(const core::vector3d<float>& position); // +0xa4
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
    virtual void setVisibilityLevel(int level);         // +0xd4
    virtual void slot54();
    virtual void slot55();
    virtual void slot56();
    virtual void slot57();
    virtual void slot58();
    virtual void slot59();
    virtual void slot60();
    virtual void slot61();
    virtual boost::intrusive_ptr<IMaterialSource> getMaterialSource(); // +0xf8
    virtual ~ISceneNode();

    const std::list<ISceneNodeAnimator*>& getAnimators() const;

    unsigned char unknown4[0x11c - 0x04];
    unsigned int flags;                                 // +0x11c, bit 0: attached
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

class ITimer {
public:
    virtual void v0(); virtual void v1(); virtual void v2();
    virtual unsigned int getRealTime();                 // +0x0c
};

struct GameView {
    unsigned char unknown0[16];
    glitch::video::IVideoDriver* driver;   // +16
    unsigned char unknown14[12];
    ITimer* timer;                         // +32
};

class Application {
public:
    static Application* GetInstance();
    unsigned char unknown0[0x179bc];
    GameView* game;   // +0x179bc
};

class LevelObject {
public:
    virtual void v000();
    virtual void v004();
    virtual void v008();
    virtual void v00c();
    virtual void v010();
    virtual void v014();
    virtual void v018();
    virtual void v01c();
    virtual void v020();
    virtual void v024();
    virtual void v028();
    virtual void v02c();
    virtual void v030();
    virtual void v034();
    virtual void v038();
    virtual void v03c();
    virtual void v040();
    virtual void v044();
    virtual void v048();
    virtual void v04c();
    virtual void v050();
    virtual void v054();
    virtual void v058();
    virtual void v05c();
    virtual void v060();
    virtual void v064();
    virtual void v068();
    virtual void v06c();
    virtual void v070();
    virtual void v074();
    virtual void v078();
    virtual void v07c();
    virtual int getMaxValue();             // +0x80
    virtual int getValue();                // +0x84

    unsigned char unknown4[0x10 - 0x4];
    glitch::scene::ISceneNode* sceneNode;   // +0x10
    unsigned char unknown14[0x2e8 - 0x14];
    glitch::scene::ISceneNode* attachNode;  // +0x2e8 (characters only)
};

class Player {
public:
    virtual void v000();
    virtual void v004();
    virtual void v008();
    virtual void v00c();
    virtual void v010();
    virtual bool isInVehicle();            // +0x14

    unsigned char unknown4[0x67a - 4];
    bool lockAssist;            // +0x67a

    static Player* s_player;
};

class GameObjectManager {
public:
    static bool isVehicle(const LevelObject* object);
    static bool isCharacter(const LevelObject* object);
};

class ScriptManager {
public:
    static ScriptManager* getInstance();
    bool isInCinematic() const;
};

// The node name is a whole string that the linker merged into another TU's
// string pool.
static const char k_mesh[] = "mesh";

class Lock {
public:
    Lock(const char* name, glitch::scene::ISceneNode* parent, bool visible);
    static Lock* getInstance();
    static void clean();
    void update();
    void setColor(bool locked);
    void setTarget(LevelObject* object);

    unsigned int blinkStart;                           // +0
    LevelObject* target;                               // +4
    glitch::scene::ISceneNode* billboard;              // +8
    boost::intrusive_ptr<glitch::video::CMaterial> material;   // +12

    static Lock* s_lock;
};

typedef glitch::core::vector3d<float> vector3df;

void Lock::setColor(bool locked)
{
    if (locked) {
        unsigned char alpha = Player::s_player->lockAssist ? 255 : 80;
        glitch::video::CMaterial* mat = material.get();
        unsigned short id = mat->renderer->getParameterID(glitch::video::ESPT_COLOR, 0);
        mat->setParameter(id, 0, glitch::video::SColor(255, 255, 255, alpha));
    } else {
        unsigned char alpha = Player::s_player->lockAssist ? 255 : 80;
        int value = target->getValue();
        int maxValue = target->getMaxValue();
        glitch::video::CMaterial* mat = material.get();
        unsigned short id = mat->renderer->getParameterID(glitch::video::ESPT_COLOR, 0);
        unsigned char red = (unsigned char)(int)((1.0f - (float)value / (float)maxValue) * 255.0f);
        mat->setParameter(id, 0, glitch::video::SColor(red, ~red, 0, alpha));
    }
}

void Lock::setTarget(LevelObject* object)
{
    target = object;
    if (object) {
        if (GameObjectManager::isVehicle(target)) {
            billboard->setScale(vector3df(2.0f, 2.0f, 2.0f));
            target->sceneNode->addChild(billboard);
            billboard->setPosition(vector3df(0.0f, 0.0f, 100.0f));
        } else if (GameObjectManager::isCharacter(target)) {
            billboard->setScale(vector3df(1.0f, 1.0f, 1.0f));
            object->attachNode->addChild(billboard);
            billboard->setPosition(vector3df(0.0f, 0.0f, 0.0f));
        }
        blinkStart = Application::GetInstance()->game->timer->getRealTime();
        setColor(false);
    } else if (billboard->flags & 1) {
        billboard->setVisible(false);
        billboard->grab();
        billboard->remove();
        billboard->drop();
    }
}

void Lock::update()
{
    if (ScriptManager::getInstance()->isInCinematic())
        setTarget(0);
    if (!target)
        return;
    if (target->getValue() <= 0) {
        setTarget(0);
        billboard->setVisible(false);
        return;
    }
    GameView* game = Application::GetInstance()->game;
    unsigned int now = game->timer->getRealTime();
    if (now >= blinkStart + 750 && now < blinkStart + 1000)
        setColor(true);
    else if (now < blinkStart + 1000)
        setColor(false);
    else
        blinkStart = game->timer->getRealTime();
    billboard->setVisible(!Player::s_player->isInVehicle());
}

void Lock::clean()
{
    if (s_lock) {
        delete s_lock;
        s_lock = 0;
    }
}

Lock::Lock(const char* name, glitch::scene::ISceneNode*, bool)
    : target(0)
{
    GameView* game = Application::GetInstance()->game;
    billboard = glitch::collada::CColladaDatabase::constructScene(
        game->driver, name, &glitch::collada::CColladaDatabase::DefaultFactory);
    billboard->getAnimators().front()->getController()->setLooping(false);
    glitch::scene::ISceneNode* mesh = GS3DStuff::FindNodeByName(billboard, k_mesh);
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

    blinkStart = game->timer->getRealTime();
}

Lock* Lock::getInstance()
{
    if (!s_lock)
        s_lock = new ("..\\..\\..\\project_vs2008/..\\sources\\Game\\Gangstar\\Lock.cpp", 16)
            Lock("./sfx_lock.bdae", 0, true);
    return s_lock;
}

// The lock-on marker, created on first use.
Lock* Lock::s_lock;
