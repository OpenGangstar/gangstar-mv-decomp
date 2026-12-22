// Reconstructed from Miami retail assembly (no WCH counterpart).
// The thrown molotov integrates its height (+0xbc) with a vertical speed
// (+0xb8) and gravity divisor (+0xc0), explodes on hitting the ground or
// when it comes within 30 units of its start point (+0x8c/+0x90), and
// notifies the thrower once the launch delay (+0x4c) elapses.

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
    virtual Vector3 GetPosition() const; // +92
    virtual void unknownSlot24();
    virtual void unknownSlot25();
    virtual void unknownSlot26();
    virtual void SetPosition(const Vector3& position); // +108
};


class PhysicAttributes {
public:
    float GetHeight(const Vector3& position, float range, int flags, bool exact);
    void ResetPlaneGrounds();
};

class Character {
public:
    void onMolotovLaunched();
};

struct ThrowState {
    unsigned char unknown00[0x04];
    float directionX;           // +0x04
    float directionY;           // +0x08
};

class Molotov : public LevelObject {
public:
    void explode(bool drawEffect);
    void Update(int elapsed);

private:
    unsigned short flags;       // +0x04
    unsigned char unknown06[0x18 - 0x06];
    PhysicAttributes* physics;  // +0x18
    unsigned char unknown1c[0x2c - 0x1c];
    ThrowState* body;           // +0x2c
    unsigned char unknown30[0x34 - 0x30];
    Character* thrower;         // +0x34
    unsigned char unknown38[0x4c - 0x38];
    int launchDelay;            // +0x4c
    int launchTimer;            // +0x50
    int flightTime;             // +0x54
    unsigned char unknown58[0x64 - 0x58];
    bool exploded;              // +0x64
    bool launching;             // +0x65
    bool checkStartDistance;    // +0x66
    unsigned char unknown67[0x8c - 0x67];
    float startX;               // +0x8c
    float startY;               // +0x90
    unsigned char unknown94[0xb8 - 0x94];
    float verticalSpeed;        // +0xb8
    float height;               // +0xbc
    float gravity;              // +0xc0
};

void Molotov::Update(int elapsed)
{
    if (body) {
        flightTime += elapsed;
        float directionX = body->directionX;
        float directionY = body->directionY;
        float delta = static_cast<float>(elapsed);
        height = verticalSpeed * delta + height;
        float newHeight = height;
        verticalSpeed = verticalSpeed - delta / gravity;
        if (newHeight > physics->GetHeight(GetPosition(), 10.0f, 0, false))
            SetPosition(Vector3(directionX * 100.0f, directionY * 100.0f, height));
        else
            explode(true);
    }
    if (launching) {
        launchTimer += elapsed;
        if (launchTimer >= launchDelay) {
            thrower->onMolotovLaunched();
            launchTimer = 0;
            launching = false;
        }
    }
    if (checkStartDistance) {
        Vector3 first = GetPosition();
        float dx2 = (first.X - startX) * (first.X - startX);
        Vector3 second = GetPosition();
        float dy2 = (second.Y - startY) * (second.Y - startY);
        if (dx2 + dy2 < 900.0f)
            explode(true);
    }
    if (exploded) {
        flags |= 16;
        exploded = false;
    }
    physics->ResetPlaneGrounds();
}
