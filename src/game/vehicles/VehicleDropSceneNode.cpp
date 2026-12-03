// Research adaptation of WCH Vehicle.cpp:4681, commit
// 69988911f45f44aa0abe5305ed57be7161e1d984. See ../world/WCH-LICENSE.txt.
namespace glitch {
namespace core {
template<class T> class CMatrix4;
}
namespace io {
class IAttributes;
struct SAttributeReadWriteOptions;
}
namespace scene {

// Miami's primary ISceneNode slots through removeChild. Uncalled interface
// declarations are partial. These declarations emit no interface metadata.
class ISceneNode {
public:
    virtual void serializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*) const;
    virtual void deserializeAttributes(io::IAttributes*, io::SAttributeReadWriteOptions*);
    virtual ~ISceneNode();
    virtual void onRegisterSceneNode();
    virtual void onAnimate(unsigned int time);
    virtual void onUpdateTime(unsigned int time);
    virtual void render(void*);
    virtual unsigned int getRenderVertexCount(void*) const;
    virtual const char* getName() const;
    virtual void setName(const char*);
    virtual void setName(const void*);
    virtual const void* getBoundingBox() const;
    virtual const void* getTransformedBoundingBox() const;
    virtual const core::CMatrix4<float>& getAbsoluteTransformation() const;
    virtual void setAbsoluteTransformation(core::CMatrix4<float>&);
    virtual core::CMatrix4<float> getRelativeTransformation() const;
    virtual void setRelativeTransformation(const core::CMatrix4<float>&);
    virtual void setVisible(bool visible);
    virtual int getID() const;
    virtual void setID(int id);
    virtual const char* getUID() const;
    virtual unsigned int getScopeID() const;
    virtual void addChild(ISceneNode* child);
    virtual bool removeChild(ISceneNode* child);
};

}

class IReferenceCounted {
public:
    bool drop() const;
};

}

class SceneNodeManager {
public:
    static SceneNodeManager* getInstance();
    bool drop(int pool, glitch::scene::ISceneNode* node);
};

class LevelObject {
public:
    virtual glitch::scene::ISceneNode* grabSceneNode(int, void***);
    virtual void dropSceneNode();
};

class Vehicle : public LevelObject {
public:
    virtual glitch::scene::ISceneNode* grabSceneNode(int, void***);
    virtual void dropSceneNode();
};

namespace {

typedef glitch::scene::ISceneNode SceneNode;
typedef glitch::IReferenceCounted Reference;

struct WheelSceneState {
    SceneNode* node;
    unsigned char beyondNode[68];
};

struct LightNodeInfo {
    int pool;
    SceneNode* firstNode;
    SceneNode* secondNode;
    SceneNode* firstDummy;
    SceneNode* secondDummy;
    unsigned char remainingState[16];
};

// Partial view of Vehicle's live storage. Fields with only a proved clearing
// access retain their offset in the name. No complete Vehicle allocation is used.
struct VehicleSceneFields {
    unsigned char beforeSceneNode[16];
    SceneNode* sceneNode;
    unsigned char beforeWheelCount[132 - 20];
    int wheelCount;
    WheelSceneState* wheels;
    unsigned char beforeSceneWords[336 - 140];
    unsigned int sceneWord336;
    unsigned int sceneWord340;
    unsigned int sceneWord344;
    unsigned int sceneWord348;
    unsigned int sceneWord352;
    unsigned int sceneWord356;
    unsigned char beforeRetainedReferences[444 - 360];
    Reference* reference444;
    Reference* reference448;
    unsigned int sceneWord452;
    unsigned char beforeAttachedNode[624 - 456];
    SceneNode* attachedNode;
    unsigned char beforeSceneWord632[632 - 628];
    unsigned int sceneWord632;
    unsigned char beforeSceneWord652[652 - 636];
    unsigned int sceneWord652;
    unsigned int sceneWord656;
    unsigned char beforePools[696 - 660];
    int firstPool;
    SceneNode* firstPooledNode;
    unsigned int sceneWord704;
    int secondPool;
    SceneNode* secondPooledNode;
    LightNodeInfo lights[3];
    unsigned char beforeSceneWord908[908 - 824];
    unsigned int sceneWord908;
    unsigned char beforeSceneFlag[1004 - 912];
    bool sceneFlag1004;
};

typedef char WheelExtent[sizeof(WheelSceneState) == 72 ? 1 : -1];
typedef char LightExtent[sizeof(LightNodeInfo) == 36 ? 1 : -1];
typedef char SceneFieldsExtent[__builtin_offsetof(VehicleSceneFields, sceneFlag1004) == 1004 ? 1 : -1];

inline void clearReference(Reference*& reference)
{
    Reference* old = reference;
    reference = 0;
    if (old)
        old->drop();
}

}

void Vehicle::dropSceneNode()
{
    VehicleSceneFields& fields = *reinterpret_cast<VehicleSceneFields*>(this);
    SceneNode* sceneNode = fields.sceneNode;
    if (fields.attachedNode) {
        fields.attachedNode->setVisible(false);
        sceneNode->addChild(fields.attachedNode);
        fields.attachedNode = 0;
    }

    LevelObject::dropSceneNode();
    fields.sceneWord908 = 0;
    fields.sceneWord652 = 0;
    fields.sceneWord656 = 0;
    fields.sceneWord336 = 0;
    fields.sceneWord340 = 0;
    fields.sceneWord344 = 0;
    fields.sceneWord348 = 0;
    fields.sceneWord352 = 0;
    fields.sceneWord356 = 0;
    clearReference(fields.reference444);
    clearReference(fields.reference448);
    fields.sceneWord452 = 0;

    for (int i = 0; i < fields.wheelCount; ++i)
        fields.wheels[i].node = 0;

    fields.sceneWord632 = 0;
    fields.sceneWord704 = 0;

    SceneNodeManager* manager = SceneNodeManager::getInstance();
    manager->drop(fields.firstPool, fields.firstPooledNode);
    manager->drop(fields.secondPool, fields.secondPooledNode);
    fields.firstPooledNode = 0;
    fields.secondPooledNode = 0;

    for (int i = 0; i < 3; ++i) {
        LightNodeInfo& light = fields.lights[i];
        if (light.firstDummy)
            light.firstDummy->removeChild(light.firstNode);
        if (light.secondDummy)
            light.secondDummy->removeChild(light.secondNode);
        manager->drop(light.pool, light.firstNode);
        manager->drop(light.pool, light.secondNode);
        light.secondNode = 0;
        light.firstNode = 0;
        light.secondDummy = 0;
        light.firstDummy = 0;
        light.pool = -1;
    }
    fields.sceneFlag1004 = true;
}
