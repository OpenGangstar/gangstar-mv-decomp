// Reconstructed from Miami retail assembly. Vehicle field accessors that retail keeps
// as copies in Boat.cpp; the Vehicle.cpp members of this file moved to the tu-vehicle unit.
// Offsets: +0x2a8 spawn type, +0x398 max health, +0x39c health.

namespace glitch { namespace core {
template<class T> class vector3d {
public:
    T X, Y, Z;
};
} }

class Box2DUserInfo;
class IMesh;

class Vehicle {
public:
    void playDriveSfx(unsigned int sound);
    void step();
    void stepPhysic();
    void CreateWheels(Box2DUserInfo* info);
    void ResetBodyPosition();
    void DestroyWheels();
    void _shiftWeight(glitch::core::vector3d<float>& weight, float amount);
    IMesh* getMesh();
    int getLeftCloseDoorFromInsideAnimation();
    int getRightCloseDoorFromInsideAnimation();
    int getSpawnType();
    void setSpawnType(int type);
    int getMaxHealth() const;
    int getHealth() const;

private:
    unsigned char unknown000[0x10];
    IMesh* mesh;                    // +0x010
    unsigned char unknown014[0x2a8 - 0x14];
    int spawnType;                  // +0x2a8
    unsigned char unknown2ac[0x398 - 0x2ac];
    int maxHealth;                  // +0x398
    int health;                     // +0x39c
};

int Vehicle::getSpawnType() { return spawnType; }
void Vehicle::setSpawnType(int type) { spawnType = type; }
int Vehicle::getMaxHealth() const { return maxHealth; }
int Vehicle::getHealth() const { return health; }
