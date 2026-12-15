// Reconstructed from Miami retail assembly (Moto, the motorbike Vehicle
// subclass). No WCH counterpart exists for these bodies.
// Partial Miami ABI view; offsets follow the retail loads and stores. The
// rider at Vehicle+0x280 is modelled as a Character with an animation
// dispatch at +0x188; argument names are inferred.

namespace glitch { namespace core {
template<class T>
class vector3d {
public:
    vector3d() {}
    vector3d(const vector3d<T>& other) : X(other.X), Y(other.Y), Z(other.Z) {}
    T X;
    T Y;
    T Z;
};
} }

namespace glitch { namespace scene { class ISceneNode; } }

namespace Structs {
struct Vehicle;
struct Moto {
    unsigned char unknown0[0xec];
    int unknownEC; // +0xec
};
}

class Character {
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
    virtual bool slot34(); // +0x88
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
    virtual void slot77();
    virtual void slot78();
    virtual void slot79();
    virtual void slot80();
    virtual void slot81();
    virtual void slot82();
    virtual void slot83();
    virtual void slot84();
    virtual void slot85();
    virtual void slot86();
    virtual void slot87();
    virtual void slot88();
    virtual void slot89();
    virtual void slot90();
    virtual void slot91();
    virtual void slot92();
    virtual void slot93();
    virtual void slot94();
    virtual void slot95();
    virtual void slot96();
    virtual void slot97();
    virtual void playAnimation(int animation, float speed, int, int, int, int); // +0x188

    unsigned char unknown4[0x64c - 4];
    int unknown64c; // +0x64c, nonzero suppresses rider animations
};

class SceneNodeManager {
public:
    static SceneNodeManager* getInstance();
    void drop(int pool, glitch::scene::ISceneNode* node);
};

// 72-byte wheel record; only the scene node at +0x04 is observed here.
struct VehicleWheel {
    unsigned char unknown0[4];
    glitch::scene::ISceneNode* node; // +0x04
    unsigned char unknown8[72 - 8];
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
    virtual void Stop(); // +0xa4

    void _processAccel(int);
    void dropSceneNode();
    void Load(const Structs::Vehicle& data);
    void collision(glitch::core::vector3d<float> point, int, Vehicle* other);
    int getProperty(int property) const;

    unsigned char unknown4[0x64 - 4];
    int unknown64;                  // +0x64
    unsigned char unknown68[0x88 - 0x68];
    VehicleWheel* wheels;           // +0x88
    unsigned char unknown8c[4];
    float maxSpeed;                 // +0x90
};

class Moto : public Vehicle {
public:
    // Declared first so this file does not own Moto's vtable.
    virtual ~Moto();
    virtual void Stop();
    void _processAccel(int);
    void _applyStopCondition();
    void _processReverse(int);
    void dropSceneNode();
    void Load(const Structs::Moto& data);
    void collision(glitch::core::vector3d<float> point, int, Vehicle* other);
    void* getSkinMesh();
    int getProperty(int property) const;
    bool isDoorOpened(bool) const;
    bool isDoorOpening(bool) const;
    int getLeftEnterAnimation() const;
    int getRightEnterAnimation() const;
    bool hasDoors() const;
    bool shouldOverrideCharacterTurn() const;
    int getLeftExitAnimation() const;
    int getRightExitAnimation() const;
    int getBurnoutAnimation() const;

private:
    unsigned char unknown94[0x1a9 - 0x94];
    bool unknown1a9;                // +0x1a9
    unsigned char unknown1aa[0x1ac - 0x1aa];
    float targetSpeed;              // +0x1ac
    unsigned char unknown1b0[0x225 - 0x1b0];
    unsigned char unknown225 : 1;   // +0x225 bit 0
    unsigned char unknown225rest : 7;
    unsigned char unknown226[0x278 - 0x226];
    void* skinMesh;                 // +0x278
    unsigned char unknown27c[0x280 - 0x27c];
    Character* rider;               // +0x280
    unsigned char unknown284[0x3d4 - 0x284];
    float unknown3d4;               // +0x3d4
    unsigned char unknown3d8[0x424 - 0x3d8];
    int unknown424;                 // +0x424
    unsigned char unknown428[0x450 - 0x428];
    bool unknown450;                // +0x450
    unsigned char unknown451[0x454 - 0x451];
    int wheelPool;                  // +0x454
    bool riderAccelerating;         // +0x458
    unsigned char unknown459[0x45c - 0x459];
    int unknown45c;                 // +0x45c
};

void Moto::_processAccel(int value)
{
    Vehicle::_processAccel(value);
    if (!riderAccelerating && rider && !unknown450) {
        if (!rider->unknown64c)
            rider->playAnimation(156, 1.0f, 0, 6, 125, 0);
        riderAccelerating = true;
    }
}

void Moto::_applyStopCondition()
{
    if (!unknown225 && unknown3d4 <= 0.5f && unknown1a9 && !unknown450) {
        if (unknown64)
            Stop();
        riderAccelerating = false;
    }
}

void Moto::dropSceneNode()
{
    Vehicle::dropSceneNode();
    unknown424 = 0;
    SceneNodeManager* manager = SceneNodeManager::getInstance();
    manager->drop(wheelPool, wheels[0].node);
    manager->drop(wheelPool, wheels[1].node);
}

void Moto::Load(const Structs::Moto& data)
{
    Vehicle::Load(reinterpret_cast<const Structs::Vehicle&>(data));
    unknown45c = data.unknownEC;
}

void Moto::collision(glitch::core::vector3d<float> point, int value, Vehicle* other)
{
    Vehicle::collision(point, value, other);
    riderAccelerating = true;
}

void* Moto::getSkinMesh()
{
    return skinMesh;
}

int Moto::getProperty(int property) const
{
    return Vehicle::getProperty(property);
}

bool Moto::isDoorOpened(bool) const
{
    return true;
}

bool Moto::isDoorOpening(bool) const
{
    return false;
}

int Moto::getLeftEnterAnimation() const
{
    return 149;
}

int Moto::getRightEnterAnimation() const
{
    return 150;
}

bool Moto::hasDoors() const
{
    return false;
}

bool Moto::shouldOverrideCharacterTurn() const
{
    return true;
}

int Moto::getLeftExitAnimation() const
{
    return 151;
}

int Moto::getRightExitAnimation() const
{
    return 152;
}

int Moto::getBurnoutAnimation() const
{
    return 23;
}
