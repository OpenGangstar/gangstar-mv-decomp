// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/combat/Rocket.cpp:154. See src/game/world/WCH-LICENSE.txt.
// Miami differences: GetHeight takes an extra 10.0f argument, a rocket that
// stays above ground explodes silently after its template lifetime, and the
// physics plane grounds are reset at the end. LevelObject slot order follows
// WeaponDestructors.cpp (GetPosition +92, SetPosition +108).

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}
};
class quaternion;
}
namespace scene { class ISceneNode; }
}

typedef glitch::core::vector3d<float> Vector3;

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
    virtual Vector3 GetPosition() const;                     // +92
    virtual const glitch::core::quaternion& GetRotation() const;
    virtual Vector3 GetRight() const;
    virtual Vector3 GetFront() const;
    virtual void SetPosition(const Vector3&);                // +108
};

class PhysicAttributes {
public:
    float GetHeight(const Vector3& position, float range, int flags, bool exact);
    void ResetPlaneGrounds();
};

class Character {
public:
    void onRocketLaunched();
};

class ITimer {
public:
    virtual void unknown0();
    virtual void unknown1();
    virtual void unknown2();
    virtual void unknown3();
    virtual unsigned int getRealTime() const;                // +16
};

struct Device {
    unsigned char unknown00[0x20];
    ITimer* timer;                                           // +0x20
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unknown00000[0x179bc];
    Device* device;                                          // +0x179bc
};

struct PhysicsBody {
    unsigned char unknown00[0x04];
    float x;                                                 // +0x04
    float y;                                                 // +0x08
};

struct RocketTemplate {
    unsigned char unknown00[0x70];
    unsigned int lifetime;                                   // +0x70
};

class Rocket : public LevelObject {
public:
    void Update(int elapsed);
    void explode(bool drawEffect);

private:
    unsigned short flags;                                    // +0x04
    unsigned char unknown06[0x18 - 0x06];
    PhysicAttributes* physics;                               // +0x18
    unsigned char unknown1c[0x2c - 0x1c];
    PhysicsBody* body;                                       // +0x2c
    RocketTemplate* rocketTemplate;                          // +0x30
    Character* launcher;                                     // +0x34
    unsigned char unknown38[0x4c - 0x38];
    int launchDelay;                                         // +0x4c
    int launchTimer;                                         // +0x50
    unsigned int launchTime;                                 // +0x54
    bool exploded;                                           // +0x58
    bool launched;                                           // +0x59
    unsigned char unknown5a[0x5c - 0x5a];
    Vector3 slope;                                           // +0x5c
    Vector3 origin;                                          // +0x68
};

void Rocket::Update(int elapsed)
{
    if (body) {
        float y = body->y * 100.0f;
        float z = (y - origin.Y) / slope.Y * slope.Z + origin.Z;
        SetPosition(Vector3(body->x * 100.0f, y, z));
    }
    if (launched) {
        launchTimer += elapsed;
        if (launchTimer >= launchDelay) {
            launcher->onRocketLaunched();
            launchTimer = 0;
            launched = false;
        }
    }
    if (GetPosition().Z <= physics->GetHeight(GetPosition(), 10.0f, 0, false)) {
        explode(true);
    } else if (Application::GetInstance()->device->timer->getRealTime() - launchTime >
               rocketTemplate->lifetime) {
        explode(false);
    }
    if (exploded) {
        flags |= 16;
        exploded = false;
    }
    physics->ResetPlaneGrounds();
}
