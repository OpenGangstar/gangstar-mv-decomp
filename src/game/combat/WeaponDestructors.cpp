// Adapted from WCH Weapon.cpp and Weapon.h at 69988911f45f44aa0abe5305ed57be7161e1d984.
// MIT notice retained in src/game/world/WCH-LICENSE.txt.
// Miami virtual declarations follow LevelObjectWithinRange.cpp and FollowCameraUpdate.cpp.
// This isolated view preserves slot order. Uncalled return types are provisional.

namespace glitch {
namespace core {
template<class T> class vector3d;
template<class T> class CMatrix4;
class quaternion;
}
namespace video { class IVideoDriver; }
namespace io { class IAttributes; class SAttributeReadWriteOptions; }
namespace scene {

class ISceneNode {
public:
    virtual void serializeAttributes(io::IAttributes*,io::SAttributeReadWriteOptions*) const;
    virtual void deserializeAttributes(io::IAttributes*,io::SAttributeReadWriteOptions*);
    virtual ~ISceneNode();
    virtual void onRegisterSceneNode();
    virtual void onAnimate(unsigned);
    virtual void onUpdateTime(unsigned);
    virtual void render(void*);
    virtual unsigned getRenderVertexCount(void*) const;
    virtual const char* getName() const;
    virtual void setName(const char*);
    virtual void setName(const void*);
    virtual const void* getBoundingBox() const;
    virtual const void* getTransformedBoundingBox() const;
    virtual const core::CMatrix4<float>& getAbsoluteTransformation() const;
    virtual void setAbsoluteTransformation(core::CMatrix4<float>&);
    virtual core::CMatrix4<float> getRelativeTransformation() const;
    virtual void setRelativeTransformation(const core::CMatrix4<float>&);
    virtual void setVisible(bool);
    virtual int getID() const;
    virtual void setID(int);
    virtual const char* getUID() const;
    virtual unsigned getScopeID() const;
    virtual void addChild(ISceneNode*);
    virtual bool removeChild(ISceneNode*);
    virtual void removeAll();
    virtual void remove();
};

}
}

typedef glitch::core::vector3d<float> Vector3;
void dropAllInOne(glitch::scene::ISceneNode* node);

class LevelObject {
public:
    virtual glitch::scene::ISceneNode* grabSceneNode(int, void***);
    virtual void dropSceneNode();
    virtual void setupSceneNode(int, glitch::scene::ISceneNode*, int, void**);
    virtual ~LevelObject();
    virtual void aiSetSource(LevelObject*);
    virtual LevelObject* aiGetSource() const;
    virtual void aiSetDestination(LevelObject*);
    virtual LevelObject* aiGetDestination() const;
    virtual void aiSetTarget(LevelObject*);
    virtual LevelObject* aiGetTarget() const;
    virtual void aiSetVehicle(LevelObject*);
    virtual LevelObject* aiGetVehicle() const;
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual Vector3 getTargetingOffset() const;
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual Vector3 GetPosition() const;
    virtual const glitch::core::quaternion& GetRotation() const;
    virtual Vector3 GetRight() const;
    virtual Vector3 GetFront() const;
    virtual void SetPosition(const Vector3&);
    virtual void SetRotation(const Vector3&);
    virtual void SetRotation(const glitch::core::quaternion&);
    virtual void moveTo(LevelObject*);
    virtual const void* getBody() const;
    virtual int getMaxHealth() const;
    virtual int getHealth() const;
    virtual bool isDead() const;
    virtual float getSpeed() const;
    virtual Vector3 getLinearVelocity() const;
    virtual float getHeight() const;
    virtual void* getSkinMesh();
    virtual void* getBoundingBox();
    virtual void Update(int);
    virtual void Stop();
    virtual void enable();
    virtual void disable();
    virtual void init();
    virtual void clean();
    virtual void applyDamage(int, int, LevelObject*);
    virtual void setAnimation(int, int, bool, int, bool);
    virtual void setAnimation(int, float, bool, int, int);
    virtual void setNextAnimation(int, int, bool, int, bool);
    virtual void debug(glitch::video::IVideoDriver*);
    virtual void playSFX(int);

private:
    // Only the primary vptr and storage through the scene-node pointer are modeled.
    unsigned int beforeSceneNode[3];
    glitch::scene::ISceneNode* sceneNode;
};

class Weapon : public LevelObject {
public:
    virtual ~Weapon();
    virtual Vector3 GetFront() const;
    virtual void debug(glitch::video::IVideoDriver*);
    virtual void AOEDamage(LevelObject*, Vector3, Vector3, float, float, int);

private:
    // Includes the rest of the observed base object. Its exact boundary is unknown.
    unsigned char beforeObjects[0x7c - 0x14];
    LevelObject* firstObject;
    LevelObject* secondObject;
    LevelObject* thirdObject;
    unsigned int unknown88;
    glitch::scene::ISceneNode* primaryEffect;
    void* primaryController;
    glitch::scene::ISceneNode* secondaryNode;
    glitch::scene::ISceneNode* secondaryEffect;
    void* secondaryController;
    unsigned char remaining[4];
};

typedef char BasePrefixSize[sizeof(LevelObject) == 0x14 ? 1 : -1];
typedef char AllocationSize[sizeof(Weapon) == 0xa4 ? 1 : -1];

Weapon::~Weapon()
{
    if (primaryEffect)
        primaryEffect->remove();
    if (secondaryEffect)
        secondaryEffect->remove();
    if (secondaryNode) {
        secondaryNode->remove();
        dropAllInOne(secondaryNode);
    }

    delete firstObject;
    firstObject = 0;
    delete thirdObject;
    thirdObject = 0;
    delete secondObject;
    secondObject = 0;
}
