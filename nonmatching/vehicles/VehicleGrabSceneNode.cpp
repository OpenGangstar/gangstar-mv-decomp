// Reconstructed from Miami retail assembly (Vehicle::grabSceneNode). No WCH
// counterpart exists for this body.
// Partial Miami ABI view; offsets follow the retail loads and stores. The
// grabbed parameter block (void* array) carries the vehicle's tuning values,
// two reference-counted resources and the optional light dummies.

namespace glitch {
class IReferenceCounted {
public:
    bool drop() const;
};
namespace core {
template<class T>
class vector3d {
public:
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d<T>& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    T X;
    T Y;
    T Z;
};
}
namespace collada { class CColladaFactory; }
namespace scene {
class IMesh : public IReferenceCounted {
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
    virtual void slot16(int); // +0x40
    virtual ISceneNodeAnimator* slot17(); // +0x44
};

struct AnimatorListNode {
    AnimatorListNode* next;
    AnimatorListNode* prev;
    ISceneNodeAnimator* element;
};

struct AnimatorList {
    AnimatorListNode* first;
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
    virtual void setVisible(bool visible); // +0x48
    virtual void slot19();
    virtual void slot20();
    virtual void slot21();
    virtual void slot22();
    virtual void addChild(ISceneNode* child); // +0x5c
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
    virtual void setPosition(const core::vector3d<float>& position); // +0xa4
    virtual void slot42();
    virtual void slot43();
    virtual void slot44();
    virtual void slot45();
    virtual void slot46(int); // +0xb8
    const AnimatorList& getAnimators() const;
    ISceneNode* getSceneNodeFromUID(const char* uid);
};
}
}

struct RefCounted : public glitch::IReferenceCounted {
    void* vtable;
    int referenceCounter;  // +4
};

inline void intrusive_ptr_add_ref(RefCounted* p) { ++p->referenceCounter; }
inline void intrusive_ptr_release(RefCounted* p) { p->drop(); }

namespace boost {
template<class T>
class intrusive_ptr {
public:
    intrusive_ptr(T* p) : px(p)
    {
        if (px != 0)
            intrusive_ptr_add_ref(px);
    }
    ~intrusive_ptr()
    {
        if (px != 0)
            intrusive_ptr_release(px);
    }
    intrusive_ptr& operator=(T* rhs)
    {
        intrusive_ptr(rhs).swap(*this);
        return *this;
    }
    void swap(intrusive_ptr& rhs)
    {
        T* tmp = px;
        px = rhs.px;
        rhs.px = tmp;
    }
    T* px;
};
}

class LevelObject {
public:
    int grabSceneNode(int type, void*** data);
};

class SceneNodeManager {
public:
    static SceneNodeManager* getInstance();
    glitch::scene::ISceneNode* grab(int pool, LevelObject* owner, int, void*** data);
    int findOrCreatePool(const char* file, int count, glitch::collada::CColladaFactory* factory);
};

class LightRegistry {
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
    virtual void registerObject(void* object);  // +92
};

struct GameDevice {
    unsigned char unobserved0[4];
    LightRegistry* registry;  // +4
};

struct GameContext {
    unsigned char unobserved0[28];
    GameDevice* device;  // +28
};

class Application {
public:
    static Application* GetInstance();
    unsigned char unobserved0[0x179bc];
    GameContext* m_context;  // +0x179bc
};

struct VehicleLightDef {
    const char* file;
    int poolSize;
    const char* firstDummy;
    const char* secondDummy;
};

struct VehicleLight {
    int pool;                               // +0
    glitch::scene::ISceneNode* firstNode;   // +4
    glitch::scene::ISceneNode* secondNode;  // +8
    glitch::scene::ISceneNode* firstDummy;  // +12
    glitch::scene::ISceneNode* secondDummy; // +16
    unsigned char unobserved20[16];
};

class Vehicle : public LevelObject {
public:
    virtual void slot0();
    int grabSceneNode(int type, void*** data);
    void _resetLights();

    unsigned char unknown4[12];
    glitch::scene::ISceneNode* node;            // +16
    unsigned char unknown20[316];
    void* tuning336;                            // +336
    void* tuning340;                            // +340
    void* tuning344;                            // +344
    void* tuning348;                            // +348
    unsigned char unknown352[92];
    boost::intrusive_ptr<RefCounted> resource444;  // +444
    boost::intrusive_ptr<RefCounted> resource448;  // +448
    void* value452;                             // +452
    unsigned char unknown456[168];
    void* registered624;                        // +624
    void* value628;                             // +628
    void* value632;                             // +632
    unsigned char unknown636[16];
    void* value652;                             // +652
    void* value656;                             // +656
    unsigned char unknown660[36];
    int sirenPool;                              // +696
    glitch::scene::ISceneNode* sirenNode;       // +700
    glitch::scene::ISceneNode* sirenParent;     // +704
    int sirenLightPool;                         // +708
    glitch::scene::ISceneNode* sirenLightNode;  // +712
    VehicleLight lights[3];                     // +716
    unsigned char unknown824[84];
    void* value908;                             // +908
    unsigned char unknown912[92];
    bool sceneNodeGrabbed;                      // +1004
};

static inline void stopFirstAnimator(glitch::scene::ISceneNode* node)
{
    glitch::scene::ISceneNodeAnimator* animator = node->getAnimators().first->element->slot17();
    if (animator)
        animator->slot16(0);
}

int Vehicle::grabSceneNode(int type, void*** data)
{
    if (!type)
        type = 17;
    const int result = LevelObject::grabSceneNode(type, data);
    GameContext* context = Application::GetInstance()->m_context;
    void** info = *data;
    value632 = info[11];
    value908 = info[0];
    value652 = info[1];
    value656 = info[2];
    tuning336 = info[3];
    tuning340 = info[4];
    tuning344 = info[5];
    tuning348 = info[6];
    resource444 = (RefCounted*)info[7];
    resource448 = (RefCounted*)info[8];
    value452 = info[9];
    registered624 = info[10];
    if (registered624)
        context->device->registry->registerObject(registered624);
    sceneNodeGrabbed = true;
    if (info[12]) {
        sirenPool = (int)info[13];
        sirenLightPool = (int)info[14];
        SceneNodeManager* manager = SceneNodeManager::getInstance();
        sirenNode = manager->grab(sirenPool, 0, 0, 0);
        sirenLightNode = manager->grab(sirenLightPool, 0, 0, 0);
        const VehicleLightDef defs[3] = {
            { "light_car_light_00.bdae", 16, "dummy_light_01-node", "dummy_light_02-node" },
            { "light_car_headlight_00.bdae", 16, "dummy_headlight_01-node", "dummy_headlight_02-node" },
            { "light_car_light_01.bdae", 16, "dummy_light_01-node", "dummy_light_02-node" },
        };
        for (int i = 0; i < 3; ++i) {
            VehicleLight& light = lights[i];
            if (light.pool < 0) {
                const int pool = manager->findOrCreatePool(defs[i].file, defs[i].poolSize, 0);
                light.pool = pool;
                light.firstNode = manager->grab(pool, 0, 0, 0);
                light.secondNode = manager->grab(pool, 0, 0, 0);
                light.firstDummy = node->getSceneNodeFromUID(defs[i].secondDummy);
                light.secondDummy = node->getSceneNodeFromUID(defs[i].firstDummy);
                if (light.firstDummy)
                    light.firstDummy->addChild(light.firstNode);
                if (light.secondDummy)
                    light.secondDummy->addChild(light.secondNode);
            }
        }
        _resetLights();
        sirenNode->setVisible(false);
        sirenLightNode->setVisible(false);
        stopFirstAnimator(sirenNode);
        stopFirstAnimator(sirenLightNode);
        sirenParent = (glitch::scene::ISceneNode*)info[12];
        sirenParent->addChild(sirenNode);
        sirenParent->addChild(sirenLightNode);
    }
    return result;
}
