// Vehicle::setupSceneNode(int, ISceneNode*, int, void**), Miami reconstruction from retail assembly.
// Adapted in outline from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/vehicles/Vehicle.cpp:4459. See src/game/world/WCH-LICENSE.txt.
// Miami adds the sitting-position dummies, starts both door animators at their end time and
// takes the body textures from the "car_texture" materials instead of loading files.
// Partial ABI views only: virtual slots without a known name are placeholders named by slot index.

namespace glitch {
class IReferenceCounted {
public:
    virtual ~IReferenceCounted();
    bool drop() const;

    int ReferenceCounter;                      // +4
};

namespace video {
class ITexture : public IReferenceCounted {};
}

namespace collada {
class CColladaFactory;

struct SMaterialImage {
    unsigned char unobserved0[16];
    video::ITexture* texture;                  // +16
};
struct SMaterialSampler {
    SMaterialImage* image;                     // +0
};
struct SMaterialParameter {
    unsigned char unobserved0[8];
    int type;                                  // +8
    unsigned char unobserved12[8];
    SMaterialSampler** sampler;                // +20
};
struct SMaterial {
    unsigned char unobserved0[16];
    int parameterCount;                        // +16
    SMaterialParameter* parameters;            // +20
};
}

namespace scene {
class ITimelineController {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void setCurrentTime(float time);  // slot 3 (+12)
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
    virtual void setLoop(bool loop);           // slot 16 (+64)

    unsigned char unobserved4[16];
    float endTime;                             // +20
};

class ISceneNodeAnimator : public virtual IReferenceCounted {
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
    virtual ITimelineController* getTimelineController(); // slot 17 (+68)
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
    virtual void addAnimator(ISceneNodeAnimator* animator); // slot 27 (+108)

    ISceneNode* getSceneNodeFromUID(const char* uid);
};
}

namespace collada {
class CColladaDatabase {
public:
    static scene::ISceneNodeAnimator* constructAnimator(const char* file, CColladaFactory* factory);
    static CColladaFactory DefaultFactory;
    const SMaterial* getMaterial(const char* name) const;
};
}
}

namespace boost {
template<class T> class intrusive_ptr {
public:
    intrusive_ptr(T* p = 0) : px(p) { if (px) ++px->ReferenceCounter; }
    ~intrusive_ptr() { if (px) px->drop(); }
    intrusive_ptr& operator=(T* rhs)
    {
        intrusive_ptr(rhs).swap(*this);
        return *this;
    }
    T* get() const { return px; }
    void swap(intrusive_ptr& rhs)
    {
        T* tmp = px;
        px = rhs.px;
        rhs.px = tmp;
    }

private:
    T* px;
};
}

struct ShadowRenderLink {
    int unobserved0;
};

class ShadowRenderable : public ShadowRenderLink {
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
    virtual void setRenderingLayer(int layer); // slot 53 (+212)
};

inline ShadowRenderable* getRenderable(ShadowRenderLink* link)
{
    return link ? static_cast<ShadowRenderable*>(link) : 0;
}

struct RootSetupRecord {
    unsigned char unobserved0[8];
    void* value;                               // +8
};

struct RootSceneNodeView {
    unsigned char unobserved0[244];
    ShadowRenderLink* renderLink;              // +244
    unsigned char unobserved248[328 - 248];
    glitch::collada::CColladaDatabase database; // +328
    unsigned char unobserved329[356 - 329];
    RootSetupRecord* record;                   // +356
};

class Application {
public:
    static Application* GetInstance();
};

class SceneNodeManager {
public:
    static SceneNodeManager* getInstance();
    void* findOrCreatePool(const char* file, int count, glitch::collada::CColladaFactory* factory);
};

extern int gNumPooledSmoke;
extern int gNumPooledFire;

class LevelObject {
public:
    void* setupSceneNode(int index, glitch::scene::ISceneNode* node, int flags, void** nodes);
};

class Vehicle : public LevelObject {
public:
    void* setupSceneNode(int index, glitch::scene::ISceneNode* node, int flags, void** nodes);

    unsigned char unobserved0[0x274];
    glitch::scene::ISceneNode* shadowNode;     // 0x274
    unsigned char unobserved278[0x294 - 0x278];
    const char* openDoorAnimation;             // 0x294
    const char* closeDoorAnimation;            // 0x298
    unsigned char unobserved29c[0x3ec - 0x29c];
    bool dayEnvMap;                            // 0x3ec
};

namespace {
const char kDoorFrontLeftNode[] = "dummy_door_front_left-node";
const char kDoorFrontRightNode[] = "dummy_door_front_right-node";
const char kSittingPosition0Node[] = "player_sitting_position_00-node";
const char kSittingPosition1Node[] = "player_sitting_position_01-node";
const char kBodyMorpherNode[] = "car_body-mesh-morpher-skin";
const char kShadowNode[] = "shadow-node";
const char kSmokeDummyNode[] = "dummy_p_smoke_00-node";
const char kSmokeEffect[] = "./p_smoke_00.bdae";
const char kFireEffect[] = "./p_fire_00.bdae";
const char kCarTextureMaterial[] = "car_texture";
const char kCarTextureDamageMaterial[] = "car_texture_damage";

inline boost::intrusive_ptr<glitch::video::ITexture> getMaterialTexture(const glitch::collada::CColladaDatabase& database,
                                                                        const char* name)
{
    boost::intrusive_ptr<glitch::video::ITexture> texture;
    const glitch::collada::SMaterial* material = database.getMaterial(name);
    if (material) {
        for (int i = 0; i < material->parameterCount; ++i) {
            const glitch::collada::SMaterialParameter& parameter = material->parameters[i];
            if (parameter.type == 11 && *parameter.sampler) {
                texture = (*parameter.sampler)->image->texture;
                break;
            }
        }
    }
    return texture;
}
}

void* Vehicle::setupSceneNode(int index, glitch::scene::ISceneNode* node, int flags, void** nodes)
{
    using namespace glitch;
    void* result = LevelObject::setupSceneNode(index, node, flags, nodes);
    Application::GetInstance();
    RootSceneNodeView* root = reinterpret_cast<RootSceneNodeView*>(node);
    nodes[0] = root->record->value;

    scene::ISceneNodeAnimator* animator =
        collada::CColladaDatabase::constructAnimator(openDoorAnimation, &collada::CColladaDatabase::DefaultFactory);
    animator->getTimelineController()->setLoop(false);
    animator->getTimelineController()->setCurrentTime(animator->getTimelineController()->endTime);
    node->addAnimator(animator);
    nodes[1] = animator;
    animator->drop();

    animator = collada::CColladaDatabase::constructAnimator(closeDoorAnimation, &collada::CColladaDatabase::DefaultFactory);
    animator->getTimelineController()->setLoop(false);
    animator->getTimelineController()->setCurrentTime(animator->getTimelineController()->endTime);
    node->addAnimator(animator);
    nodes[2] = animator;
    animator->drop();

    nodes[3] = node->getSceneNodeFromUID(kDoorFrontLeftNode);
    nodes[4] = node->getSceneNodeFromUID(kDoorFrontRightNode);
    nodes[5] = node->getSceneNodeFromUID(kSittingPosition0Node);
    nodes[6] = node->getSceneNodeFromUID(kSittingPosition1Node);
    nodes[9] = node->getSceneNodeFromUID(kBodyMorpherNode);

    scene::ISceneNode* shadow = node->getSceneNodeFromUID(kShadowNode);
    shadowNode = shadow;
    if (shadow)
        getRenderable(reinterpret_cast<RootSceneNodeView*>(shadow)->renderLink)->setRenderingLayer(1);
    nodes[10] = shadow;

    nodes[12] = node->getSceneNodeFromUID(kSmokeDummyNode);
    if (nodes[12]) {
        nodes[13] = SceneNodeManager::getInstance()->findOrCreatePool(kSmokeEffect, gNumPooledSmoke, 0);
        nodes[14] = SceneNodeManager::getInstance()->findOrCreatePool(kFireEffect, gNumPooledFire, 0);
    }
    dayEnvMap = true;

    boost::intrusive_ptr<video::ITexture> texture = getMaterialTexture(root->database, kCarTextureMaterial);
    boost::intrusive_ptr<video::ITexture> damageTexture = getMaterialTexture(root->database, kCarTextureDamageMaterial);
    nodes[7] = texture.get();
    nodes[8] = damageTexture.get();
    return result;
}
