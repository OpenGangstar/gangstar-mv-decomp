// Reconstructed from Miami retail assembly (Boat, the watercraft Vehicle
// subclass). No WCH counterpart exists for these bodies.
// Partial Miami ABI view; offsets follow the retail loads and stores.

class b2Body;

namespace Structs {
struct Vehicle;
struct Boat {
    unsigned char unknown0[0xec];
    bool unknownEC;    // +0xec
    unsigned char unknownED[0xf0 - 0xed];
    int unknownF0;     // +0xf0, converted to float on load
};
}

class Vehicle {
public:
    void Load(const Structs::Vehicle& data);
    void init();
    void stopDriving();
    void startDriving();
};

class Boat : public Vehicle {
public:
    void Load(const Structs::Boat& data);
    void stopDriving();
    void startDriving();
    void init();
    void loadExplosion();
    void* getSkinMesh();
    int getLeftEnterAnimation() const;
    int getRightEnterAnimation() const;
    int getLeftExitAnimation() const;
    int getRightExitAnimation() const;
    bool isDoorOpened(bool) const;
    bool isDoorOpening(bool) const;
    bool hasDoors() const;
    bool hasWheels() const;
    bool isDoorClear(bool, b2Body*);

private:
    unsigned char unknown0[0x125];
    bool unknown125;                 // +0x125
    unsigned char unknown126[0x278 - 0x126];
    void* skinMesh;                  // +0x278
    unsigned char unknown27c[0x3c4 - 0x27c];
    int explosionState3c4;           // +0x3c4
    int explosionState3c8;           // +0x3c8
    unsigned char unknown3cc[0x424 - 0x3cc];
    int unknown424;                  // +0x424
    unsigned char unknown428[0x43c - 0x428];
    bool unknown43c;                 // +0x43c
    unsigned char unknown43d[0x448 - 0x43d];
    int drivingState;                // +0x448
    unsigned char unknown44c[0x458 - 0x44c];
    float unknown458;                // +0x458
};

void Boat::Load(const Structs::Boat& data)
{
    Vehicle::Load(reinterpret_cast<const Structs::Vehicle&>(data));
    unknown43c = data.unknownEC;
    unknown458 = data.unknownF0;
}

void Boat::stopDriving()
{
    if (unknown424)
        drivingState = 3;
    Vehicle::stopDriving();
}

void Boat::startDriving()
{
    if (unknown424)
        drivingState = 1;
    Vehicle::startDriving();
}

void Boat::init()
{
    Vehicle::init();
    unknown125 = true;
}

void Boat::loadExplosion()
{
    explosionState3c4 = 0;
    explosionState3c8 = 0;
}

void* Boat::getSkinMesh()
{
    return skinMesh;
}

int Boat::getLeftEnterAnimation() const
{
    return -1;
}

int Boat::getRightEnterAnimation() const
{
    return -1;
}

int Boat::getLeftExitAnimation() const
{
    return -1;
}

int Boat::getRightExitAnimation() const
{
    return -1;
}

bool Boat::isDoorOpened(bool) const
{
    return true;
}

bool Boat::isDoorOpening(bool) const
{
    return false;
}

bool Boat::hasDoors() const
{
    return false;
}

bool Boat::hasWheels() const
{
    return false;
}

bool Boat::isDoorClear(bool, b2Body*)
{
    return true;
}
