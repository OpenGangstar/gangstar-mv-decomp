// Molotov destructors (D1, D2 and the deleting D0), the Rocket destructor shape with Miami offsets.
// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/combat/Rocket.cpp:126 and Rocket.h. MIT notice retained in
// src/game/world/WCH-LICENSE.txt. The LevelObject virtual declarations follow
// src/game/combat/WeaponDestructors.cpp; uncalled return types are provisional.
//
// Only the deleting destructor (D0) is selected. Defining the destructor also
// emits D1, D2 and, because ~Rocket is the key function, the Rocket vtable. The
// generic GOT profile links those uncredited extra definitions at their retail
// addresses, so D0's call to D1 resolves exactly as in retail.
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
    // Storage before the first Rocket field is not modeled here.
    unsigned char levelObjectData[20];
};

class b2Body {
public:
    unsigned char unobserved0[144];
    void* userData;
};

class b2World {
public:
    void DestroyBody(b2Body* body);
};

class Box2DUserInfo {
public:
    ~Box2DUserInfo();
    static void Free(void* storage);
};

class PhysicAttributes {
public:
    ~PhysicAttributes();
    static b2World* s_world;
};

class Character {
public:
    void onMolotovLaunched();
};

class Weapon;

// Miami offsets are inferred from Molotov D1; other fields are padding. getBody is
// declared before the destructor so the vtable is not emitted here.
class Molotov : public LevelObject {
public:
    virtual const void* getBody() const;
    virtual ~Molotov();

private:
    PhysicAttributes* physics;          // +24
    unsigned char unobserved28[16];
    b2Body* body;                       // +44
    Weapon* weapon;                     // +48
    Character* owner;                   // +52
    unsigned char unobserved56[24];
    int launchTimer;                    // +80
    int unknown84;                      // +84
    unsigned char unobserved88[13];
    bool launched;                      // +101
};

Molotov::~Molotov()
{
    if (body) {
        Box2DUserInfo* info = static_cast<Box2DUserInfo*>(body->userData);
        if (info) {
            info->~Box2DUserInfo();
            Box2DUserInfo::Free(info);
            body->userData = 0;
        }
        PhysicAttributes::s_world->DestroyBody(body);
        body = 0;
    }
    if (physics) {
        delete physics;
        physics = 0;
    }
    if (launched) {
        owner->onMolotovLaunched();
        launchTimer = 0;
        launched = false;
    }
    unknown84 = 0;
}
