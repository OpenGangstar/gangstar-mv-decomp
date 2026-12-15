// Reconstructed from Miami retail assembly (Helicopter, the rotorcraft
// Vehicle subclass). No WCH counterpart exists for these bodies.
// Partial Miami ABI view; offsets follow the retail loads and stores.

namespace Structs {
struct Vehicle;
struct Helicopter;
}

class LevelObject {
public:
    bool isEnabled() const;
    void Stop();
};

struct VehicleWheel {
    unsigned char unknown0[0x30];
    float spin;                      // +0x30
    unsigned char unknown34[0x48 - 0x34];
};

struct HelicopterBody {
    unsigned char unknown0[0x40];
    float velocityX;                 // +0x40
    float velocityY;                 // +0x44
};

class Vehicle : public LevelObject {
public:
    void Load(const Structs::Vehicle& data);
    void init();
    int getProperty(int property) const;
    void _adjustEnginePitch(unsigned int);

    unsigned char unknown0[0x88];
    VehicleWheel* wheels;            // +0x88
};

class Helicopter : public Vehicle {
public:
    bool hasWheels() const;
    bool hasDoors() const;
    void _processAccel(int);
    void _processBrake(int);
    void UpdateCarSounds();
    void tipRotorBlades(float pitch, float roll);
    void cleanupRotorCollision();
    void playDriveSfx(unsigned int);
    int getLeftEnterAnimation() const;
    int getRightEnterAnimation() const;
    int getLeftExitAnimation() const;
    int getRightExitAnimation() const;
    void Load(const Structs::Helicopter& data);
    int getProperty(int property) const;
    void Stop();
    void init();

private:
    unsigned char unknown8c[0x134 - 0x8c];
    float unknown134;                // +0x134
    float unknown138;                // +0x138
    float unknown13c;                // +0x13c
    unsigned char unknown140[0x180 - 0x140];
    unsigned int motionFlags;        // +0x180
    unsigned char unknown184[0x250 - 0x184];
    HelicopterBody* body;            // +0x250
    unsigned char unknown254[0x420 - 0x254];
    float unknown420;                // +0x420
    unsigned char unknown424[0x434 - 0x424];
    float rotorPitch;                // +0x434
    float rotorRoll;                 // +0x438
    float unknown43c;                // +0x43c
    int unknown440;                  // +0x440
};

bool Helicopter::hasWheels() const
{
    return false;
}

bool Helicopter::hasDoors() const
{
    return true;
}

void Helicopter::_processAccel(int)
{
}

void Helicopter::_processBrake(int)
{
}

void Helicopter::UpdateCarSounds()
{
}

void Helicopter::tipRotorBlades(float pitch, float roll)
{
    rotorPitch = pitch;
    rotorRoll = roll;
}

void Helicopter::cleanupRotorCollision()
{
}

void Helicopter::playDriveSfx(unsigned int)
{
}

int Helicopter::getLeftEnterAnimation() const
{
    return 149;
}

int Helicopter::getRightEnterAnimation() const
{
    return 150;
}

int Helicopter::getLeftExitAnimation() const
{
    return 151;
}

int Helicopter::getRightExitAnimation() const
{
    return 152;
}

void Helicopter::Load(const Structs::Helicopter& data)
{
    Vehicle::Load(reinterpret_cast<const Structs::Vehicle&>(data));
}

int Helicopter::getProperty(int property) const
{
    return Vehicle::getProperty(property);
}

void Helicopter::Stop()
{
    if (isEnabled()) {
        LevelObject::Stop();
        motionFlags &= ~7u;
        unknown134 = 0;
        unknown138 = 0;
        unknown13c = 0;
        HelicopterBody* const helicopterBody = body;
        helicopterBody->velocityY = 0;
        helicopterBody->velocityX = 0;
        _adjustEnginePitch(0);
        wheels[0].spin = 0;
        wheels[1].spin = 0;
        wheels[2].spin = 0;
        wheels[3].spin = 0;
    }
}

void Helicopter::init()
{
    Vehicle::init();
    rotorPitch = 0;
    rotorRoll = 0;
    unknown43c = 0;
    unknown440 = 0;
    unknown420 = 0;
}
