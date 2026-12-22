// Reconstructed from Miami retail assembly (Vehicle state queries and small
// setters). No WCH counterpart exists for these bodies.
// Partial Miami ABI view; offsets follow the retail loads and stores.

extern "C" void* memcpy(void* destination, const void* source, unsigned int size);

namespace glitch {
namespace core {
template<class T>
class vector3d {
public:
    vector3d() {}
    vector3d(T x, T y, T z) : X(x), Y(y), Z(z) {}
    vector3d(const vector3d<T>& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    vector3d<T> operator-() const { return vector3d<T>(-X, -Y, -Z); }
    T X;
    T Y;
    T Z;
};
template<class T> struct aabbox3d;

// Copy keeps the retail shape: identity flag cleared, then one 65-byte copy.
template<class T>
class CMatrix4 {
public:
    CMatrix4(const CMatrix4<T>& other) : definitelyIdentityMatrix(false) { *this = other; }
    CMatrix4<T>& operator=(const CMatrix4<T>& other)
    {
        memcpy(M, other.M, 16 * sizeof(T) + 1);
        return *this;
    }
    T M[16];
    bool definitelyIdentityMatrix;
};
typedef CMatrix4<float> matrix4;
}
namespace scene {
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
    virtual const core::aabbox3d<float>& getBoundingBox() const; // +0x34
    virtual const core::matrix4& getAbsoluteTransformation() const; // +0x38
    core::vector3d<float> getAbsolutePosition() const;
};
}
}

class Character;

class PhysicAttributes {
public:
    float GetWaterHeight(const glitch::core::vector3d<float>& position);
};

class CollisionMesh {
public:
    const glitch::core::aabbox3d<float>& getAABB() const;
    void* mesh;
};

class ITimer {
public:
    virtual void slot0();
    virtual void slot1();
    virtual void slot2();
    virtual void slot3();
    virtual int getTime(); // +0x10
};

struct GameClock {
    unsigned char unknown0[0x20];
    ITimer* timer; // +0x20
};

class Application {
public:
    static Application* GetInstance();
    unsigned char unknown0[0x179bc];
    GameClock* clock; // +0x179bc
};

struct VehicleBody {
    unsigned char unknown0[0x40];
    float linearVelocityX; // +0x40
    float linearVelocityY; // +0x44
};

struct VehicleWheel {
    unsigned char unknown0[0x34];
    bool onGround; // +0x34
    unsigned char unknown35[0x48 - 0x35];
};

struct PassengerList {
    Character** start;
    Character** finish;
    bool empty() const { return start == finish; }
    unsigned int size() const { return finish - start; }
    Character*& operator[](unsigned int n) { return *(start + n); }
};

class Vehicle {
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
    virtual glitch::core::vector3d<float> getPosition() const; // +0x5c
    virtual void slot24();
    virtual void slot25();
    virtual void slot26();
    virtual void slot27();
    virtual void slot28();
    virtual void slot29();
    virtual void slot30();
    virtual VehicleBody* getPhysicsBody() const; // +0x7c
    virtual void slot32();
    virtual void slot33();
    virtual void slot34();
    virtual void slot35();
    virtual void slot36();
    virtual void slot37();
    virtual void slot38();
    virtual void slot39();
    virtual void slot40();
    virtual void Stop(); // +0xa4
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
    virtual void slot53();
    virtual void slot54();
    virtual void slot55();
    virtual void slot56();
    virtual void slot57();
    virtual void slot58();
    virtual void slot59();
    virtual void slot60();
    virtual void slot61();
    virtual void slot62();
    virtual void slot63();
    virtual void slot64();
    virtual void slot65();
    virtual void slot66();
    virtual void slot67();
    virtual void slot68();
    virtual void slot69();
    virtual void slot70();
    virtual void slot71();
    virtual void slot72();
    virtual void slot73();
    virtual void slot74();
    virtual void slot75();
    virtual void slot76();
    virtual bool slot77(); // +0x134

    void removePassenger(Character* passenger);
    void setProperty(int property, int value);
    void _applyStopCondition();
    const glitch::core::aabbox3d<float>& getBoundingBox();
    glitch::core::vector3d<float> getDoorPosition(int door) const;
    bool isInWater() const;
    bool isCompletelyGrounded() const;
    bool isAirborne() const;
    bool hasAWheelDown() const;
    void setFireSwitch(bool enabled);
    void persistCollision(int flags);
    glitch::core::vector3d<float> getLinearVelocity() const;
    int getOpenedDoors() const;
    float getHeight() const;
    float getSpeed() const;
    void _processReverse(int);
    void closeAllDoors();
    glitch::core::vector3d<float> getDoorFront(int door) const;

    glitch::scene::ISceneNode* getDoorDummy(int door) const;
    void closeDoor(bool left);

    unsigned char unknown4[0x18 - 0x4];
    PhysicAttributes* physicAttributes; // +0x18
    unsigned char unknown1c[0x84 - 0x1c];
    int wheelCount; // +0x84
    VehicleWheel* wheels; // +0x88
    unsigned char unknown8c[0x90 - 0x8c];
    float maxSpeed; // +0x90
    unsigned char unknown94[0x100 - 0x94];
    int fireStartTime; // +0x100
    int fireTime; // +0x104
    unsigned char unknown108[0x160 - 0x108];
    glitch::scene::ISceneNode* lodNode; // +0x160
    unsigned char unknown164[0x180 - 0x164];
    unsigned int stateFlags; // +0x180
    unsigned char unknown184[0x190 - 0x184];
    float reverseFactor; // +0x190
    unsigned char unknown194[0x1a9 - 0x194];
    bool unknown1a9; // +0x1a9
    unsigned char unknown1aa[0x1ac - 0x1aa];
    float targetSpeed; // +0x1ac
    unsigned char unknown1b0[0x225 - 0x1b0];
    unsigned char unknown225 : 1; // +0x225 bit 0
    unsigned char unknown225rest : 7;
    unsigned char collisionFlags; // +0x226
    unsigned char unknown227[0x228 - 0x227];
    int collisionTime; // +0x228
    unsigned char unknown22c[0x26c - 0x22c];
    float groundOffset; // +0x26c
    unsigned char unknown270[0x278 - 0x270];
    glitch::scene::ISceneNode* skinNode; // +0x278
    unsigned char unknown27c[0x344 - 0x27c];
    void* collisionMeshData; // +0x344
    CollisionMesh collisionMesh; // +0x348
    unsigned char unknown34c[0x386 - 0x34c];
    bool fireSwitch; // +0x386
    unsigned char unknown387[0x3d4 - 0x387];
    float speed; // +0x3d4
    unsigned char unknown3d8[0x3f4 - 0x3d8];
    bool leftDoorClosed; // +0x3f4
    bool rightDoorClosed; // +0x3f5
    unsigned char unknown3f6[0x3fa - 0x3f6];
    bool unknown3fa; // +0x3fa
    unsigned char unknown3fb[0x410 - 0x3fb];
    PassengerList passengers; // +0x410
};

void Vehicle::removePassenger(Character* passenger)
{
    if (passengers.empty())
        return;
    for (int i = 0; i < passengers.size(); ++i) {
        if (passengers[i] == passenger)
            passengers[i] = 0;
    }
}

void Vehicle::setProperty(int property, int value)
{
    switch (property) {
    case 70:
        if (!value)
            stateFlags &= ~0x8000000;
        else
            stateFlags |= 0x8000000;
        break;
    case 144:
        if (slot77())
            unknown3fa = value != 0;
        break;
    }
}

void Vehicle::_applyStopCondition()
{
    if (!unknown225 && speed <= 0.5f && unknown1a9)
        Stop();
}

const glitch::core::aabbox3d<float>& Vehicle::getBoundingBox()
{
    if (collisionMeshData)
        return collisionMesh.getAABB();
    if (lodNode)
        return lodNode->getBoundingBox();
    return skinNode->getBoundingBox();
}

glitch::core::vector3d<float> Vehicle::getDoorPosition(int door) const
{
    if (getDoorDummy(door))
        return getDoorDummy(door)->getAbsolutePosition();
    return glitch::core::vector3d<float>(-1.0f, -1.0f, -1.0f);
}

bool Vehicle::isInWater() const
{
    const glitch::core::vector3d<float> position = getPosition();
    return position.Z < physicAttributes->GetWaterHeight(position);
}

bool Vehicle::isCompletelyGrounded() const
{
    for (int i = 0; i < wheelCount; ++i) {
        if (!wheels[i].onGround)
            return false;
    }
    return true;
}

bool Vehicle::isAirborne() const
{
    for (int i = 0; i < wheelCount; ++i) {
        if (wheels[i].onGround)
            return false;
    }
    return true;
}

bool Vehicle::hasAWheelDown() const
{
    for (int i = 0; i < wheelCount; ++i) {
        if (wheels[i].onGround)
            return true;
    }
    return false;
}

void Vehicle::setFireSwitch(bool enabled)
{
    fireSwitch = enabled;
    fireStartTime = fireTime = Application::GetInstance()->clock->timer->getTime();
}

void Vehicle::persistCollision(int flags)
{
    collisionFlags |= flags;
    collisionTime = Application::GetInstance()->clock->timer->getTime();
}

glitch::core::vector3d<float> Vehicle::getLinearVelocity() const
{
    return glitch::core::vector3d<float>(getPhysicsBody()->linearVelocityX, getPhysicsBody()->linearVelocityY, 0.0f);
}

int Vehicle::getOpenedDoors() const
{
    return (!leftDoorClosed ? 1 : 0) | (!rightDoorClosed ? 2 : 0);
}

float Vehicle::getHeight() const
{
    return getPosition().Z - groundOffset;
}

float Vehicle::getSpeed() const
{
    return speed / 1000.0f * 3600.0f;
}

void Vehicle::_processReverse(int)
{
    targetSpeed = -maxSpeed * reverseFactor;
}

void Vehicle::closeAllDoors()
{
    closeDoor(true);
    closeDoor(false);
}

glitch::core::vector3d<float> Vehicle::getDoorFront(int door) const
{
    const glitch::core::matrix4 transform(getDoorDummy(door)->getAbsoluteTransformation());
    const glitch::core::vector3d<float> front(transform.M[4], transform.M[5], transform.M[6]);
    return -front;
}
