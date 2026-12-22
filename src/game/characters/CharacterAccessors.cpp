// Reconstructed from Miami retail assembly.
// Partial Miami ABI view only; slot and field names are provisional.

namespace glitch {
namespace core {
template<class T> class vector3d {
public:
    vector3d() {}
    vector3d(const vector3d& other) : X(other.X), Y(other.Y), Z(other.Z) {}

    T X, Y, Z;
};
}
}

class Character;
class Vehicle;

struct VehicleDispatch {
    void* unknown0[69];
    void (*motionPitch)(Vehicle*, float); // +276
};

class Vehicle {
public:
    void accelerate(float value);
    void brake(float value);

    const VehicleDispatch* dispatch;
};

class CharacterSFXManager {
public:
    static CharacterSFXManager* getInstance();
    void playSFX(Character* character, int id) const;
};

struct CharacterDispatch {
    void* unknown0[23];
    glitch::core::vector3d<float> (*GetPosition)(const Character*); // +92
};

class Character {
public:
    bool isDead() const;
    void allowCatchup();
    int getCoverIdleAnim() const;
    void playSFX(int id);
    void leaveCombat();
    float getHeight() const;
    bool hasGun() const;
    void accelerate(float value);
    glitch::core::vector3d<float> getCoverDestination() const;
    int damageArmor(int damage);
    void brake(float value);
    void motionPitch(float value);

    void lowerWeapon(bool immediate);

private:
    const CharacterDispatch* dispatch;
    unsigned char unknown4[0x3d6 - 0x4];
    bool coverFacingLeft;                         // +982
    unsigned char unknown983[0x3e8 - 0x3d7];
    glitch::core::vector3d<float> coverDestination; // +1000
    unsigned char unknown1012[0x468 - 0x3f4];
    float acceleration;                           // +1128
    float braking;                                // +1132
    unsigned char unknown1136[0x478 - 0x470];
    float pitch;                                  // +1144
    unsigned char unknown1148[0x558 - 0x47c];
    Vehicle* vehicle;                             // +1368
    unsigned char unknown1372[0x57c - 0x55c];
    int armor;                                    // +1404
    unsigned char unknown1408[0x584 - 0x580];
    unsigned int movementFlags;                   // +1412
    unsigned char unknown1416[0x688 - 0x588];
    int combatTarget;                             // +1672
    unsigned char unknown1676[0x6b4 - 0x68c];
    int weaponType;                               // +1716
};

bool Character::isDead() const
{
    if (movementFlags & 0x4000)
        return true;
    return (movementFlags >> 13) & 1;
}

void Character::allowCatchup()
{
    movementFlags |= 0x100;
}

int Character::getCoverIdleAnim() const
{
    return coverFacingLeft ? 84 : 86;
}

void Character::playSFX(int id)
{
    CharacterSFXManager::getInstance()->playSFX(this, id);
}

void Character::leaveCombat()
{
    lowerWeapon(true);
    combatTarget = 0;
}

float Character::getHeight() const
{
    return dispatch->GetPosition(this).Z;
}

bool Character::hasGun() const
{
    return weaponType > 2;
}

void Character::accelerate(float value)
{
    acceleration = value;
    if (vehicle)
        vehicle->accelerate(value);
}

glitch::core::vector3d<float> Character::getCoverDestination() const
{
    return coverDestination;
}

int Character::damageArmor(int damage)
{
    armor -= damage;
    if (armor < 0) {
        int remaining = -armor;
        armor = 0;
        return remaining;
    }
    return 0;
}

void Character::brake(float value)
{
    braking = value;
    if (vehicle)
        vehicle->brake(value);
}

void Character::motionPitch(float value)
{
    pitch = value;
    if (vehicle)
        vehicle->dispatch->motionPitch(vehicle, value);
}
