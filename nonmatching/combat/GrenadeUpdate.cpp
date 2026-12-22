// Reconstructed from Miami retail assembly (no WCH counterpart).
// The thrown grenade integrates its height (+0xb8) with a vertical speed
// (+0xb4) and gravity divisor (+0xbc). On hitting the ground it bounces:
// the physics state (virtual slot 31, +124) loses speed by the material's
// bounce factor and the vertical speed is reflected. It explodes when the
// owner's fuse time (+0x70 of the object at +0x30) has elapsed since
// spawn (+0x5c).

extern "C" float fabsf(float);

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

class PhysicState;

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
    virtual Vector3 GetPosition() const; // +92
    virtual void unknownSlot24();
    virtual void unknownSlot25();
    virtual void unknownSlot26();
    virtual void SetPosition(const Vector3& position); // +108
    virtual void unknownSlot28();
    virtual void unknownSlot29();
    virtual void unknownSlot30();
    virtual PhysicState* getPhysicState(); // +124
};


class PhysicAttributes {
public:
    float GetHeight(const Vector3& position, float range, int flags, bool exact);
    void ResetPlaneGrounds();
};


class Character {
public:
    void onGrenadeLaunched();
};

struct BounceMaterial {
    unsigned char unknown00[0x1c];
    float bounce;               // +0x1c
};

struct PhysicState {
    unsigned char unknown00[0x40];
    float speedX;               // +0x40
    float speedY;               // +0x44
    unsigned char unknown48[0x64 - 0x48];
    BounceMaterial* material;   // +0x64
};

struct ThrowState {
    unsigned char unknown00[0x04];
    float directionX;           // +0x04
    float directionY;           // +0x08
};

struct GrenadeOwnerState {
    unsigned char unknown00[0x70];
    unsigned int fuseTime;      // +0x70
};

class ITimer {
public:
    virtual void unknownSlot0();
    virtual void unknownSlot1();
    virtual void unknownSlot2();
    virtual void unknownSlot3();
    virtual unsigned int getTime();         // +16
};

struct Device {
    unsigned char unknown00[0x20];
    ITimer* timer;                          // +0x20
};

class Application {
public:
    static Application* GetInstance();

    unsigned char unknown00000[0x179bc];
    Device* device;                         // +0x179bc
};

class Grenade : public LevelObject {
public:
    void explode(bool drawEffect);
    void Update(int elapsed);

private:
    unsigned short flags;       // +0x04
    unsigned char unknown06[0x18 - 0x06];
    PhysicAttributes* physics;  // +0x18
    unsigned char unknown1c[0x2c - 0x1c];
    ThrowState* body;           // +0x2c
    GrenadeOwnerState* owner;   // +0x30
    Character* thrower;         // +0x34
    unsigned char unknown38[0x4c - 0x38];
    int launchDelay;            // +0x4c
    int launchTimer;            // +0x50
    int flightTime;             // +0x54
    unsigned char unknown58[0x5c - 0x58];
    unsigned int spawnTime;     // +0x5c
    bool exploded;              // +0x60
    bool launching;             // +0x61
    unsigned char unknown62[0xb4 - 0x62];
    float verticalSpeed;        // +0xb4
    float height;               // +0xb8
    float gravity;              // +0xbc
};

void Grenade::Update(int elapsed)
{
    if (body) {
        flightTime += elapsed;
        float x = body->directionX * 100.0f;
        float y = body->directionY * 100.0f;
        float delta = static_cast<float>(elapsed);
        height = verticalSpeed * delta + height;
        float newHeight = height;
        verticalSpeed = verticalSpeed - delta / gravity;
        if (newHeight > physics->GetHeight(GetPosition(), 10.0f, 0, false)) {
            SetPosition(Vector3(x, y, height));
        } else {
            PhysicState* current = getPhysicState();
            float speedY = current->speedY;
            float speedX = current->speedX;
            float bounce = getPhysicState()->material->bounce;
            PhysicState* state = getPhysicState();
            state->speedY = speedY * bounce;
            state->speedX = speedX * bounce;
            verticalSpeed = bounce * fabsf(verticalSpeed);
            SetPosition(Vector3(x, y, physics->GetHeight(GetPosition(), 10.0f, 0, false) + 1.0f));
        }
        physics->ResetPlaneGrounds();
    }
    if (launching) {
        launchTimer += elapsed;
        if (launchTimer >= launchDelay) {
            thrower->onGrenadeLaunched();
            launchTimer = 0;
            launching = false;
        }
    }
    if (Application::GetInstance()->device->timer->getTime() - spawnTime > owner->fuseTime)
        explode(true);
    if (exploded) {
        flags |= 16;
        exploded = false;
    }
}
