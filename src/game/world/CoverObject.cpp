// Translation unit Game/Gangstar/CoverObject.cpp (CoverObject.cpp#12278),
// in retail address order. Reconstructed from Miami retail assembly.
// Partial Miami ABI views: LevelObject's 52 virtual slots follow its retail
// vtable, and only its 44-byte extent is modelled. The destructor is
// CoverObject's key function, so this file emits _ZTV11CoverObject, as
// retail does. CoverObject::Load is not matched yet.

namespace glitch {
namespace core {
template <class T> struct vector3d {
    T X, Y, Z;
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
};
class quaternion;
}
namespace scene { class ISceneNode; }
namespace video { class IVideoDriver; }
}

typedef glitch::core::vector3d<float> Vec3;

typedef void (*SceneNodeCleanup)(void*, glitch::scene::ISceneNode*, int, char*);

class b2Body;

class b2World {
public:
    void DestroyBody(b2Body* body);
};

class PhysicAttributes {
public:
    static b2World* s_world;
};

class LevelObject {
public:
    virtual void* grabSceneNode(int, void***);                        // 0
    virtual void dropSceneNode();
    virtual SceneNodeCleanup setupSceneNode(int, glitch::scene::ISceneNode*, int, void**);
    virtual ~LevelObject();
    virtual void aiSetSource(LevelObject*);                           // 5
    virtual LevelObject* aiGetSource() const;
    virtual void aiSetDestination(LevelObject*);
    virtual LevelObject* aiGetDestination() const;
    virtual void aiSetTarget(LevelObject*);
    virtual LevelObject* aiGetTarget() const;                         // 10
    virtual void aiSetVehicle(LevelObject*);
    virtual LevelObject* aiGetVehicle() const;
    virtual int getProperty(int) const;
    virtual void setProperty(int, int);
    virtual Vec3 getTargetingOffset() const;                          // 15
    virtual void WarmUp();
    virtual void OnSpawn();
    virtual void OnDespawn();
    virtual void setSpawnType(int);
    virtual int getSpawnType();                                       // 20
    virtual unsigned short GetMatID() const;
    virtual unsigned short GetTriID() const;
    virtual Vec3 GetPosition() const;                                 // 23 (+0x5c)
    virtual const glitch::core::quaternion& GetRotation() const;
    virtual Vec3 GetRight() const;                                    // 25
    virtual Vec3 GetFront() const;
    virtual void SetPosition(const Vec3&);
    virtual void SetRotation(const Vec3&);
    virtual void SetRotation(const glitch::core::quaternion&);
    virtual void moveTo(LevelObject*);                                // 30
    virtual const void* getBody() const;
    virtual int getMaxHealth() const;                                 // 32 (+0x80)
    virtual int getHealth() const;                                    // 33 (+0x84)
    virtual bool isDead() const;
    virtual float getSpeed() const;                                   // 35
    virtual Vec3 getLinearVelocity() const;
    virtual float getHeight() const;
    virtual glitch::scene::ISceneNode* getSkinMesh();
    virtual void* getBoundingBox();
    virtual void Update(int);                                         // 40
    virtual void Stop();
    virtual void enable();                                            // 42 (+0xa8)
    virtual void disable();                                           // 43 (+0xac)
    virtual void init();
    virtual void clean();                                             // 45
    virtual int applyDamage(int, int, LevelObject*);
    virtual void setAnimation(int, int, bool, int, bool);
    virtual void setAnimation(int, float, bool, int, int);
    virtual void setNextAnimation(int, int, bool, int, bool);
    virtual void debug(glitch::video::IVideoDriver*);                 // 50
    virtual void playSFX(int);

    LevelObject();

private:
    unsigned char unknown4[40];
};

class CoverObject : public LevelObject {
public:
    CoverObject();
    virtual ~CoverObject();

private:
    b2Body* body; // +44
};

CoverObject::~CoverObject()
{
    PhysicAttributes::s_world->DestroyBody(body);
    body = 0;
}

CoverObject::CoverObject()
{
    body = 0;
}
