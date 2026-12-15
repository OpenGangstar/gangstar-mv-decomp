// Adapted from gangstar-wch-decomp 69988911f45f44aa0abe5305ed57be7161e1d984,
// src/game/vehicles/Vehicle.cpp:336-354, 596-621, 737, 1231, 1447.
// See src/game/world/WCH-LICENSE.txt. reverse, getWheel, getDoorDummy and
// getSpawnInitialSpeed are reconstructed from Miami retail assembly.
// Partial Miami view. Offsets come from the Miami retail accesses; names follow
// WCH where the operation matches. Dispatch slots are modelled as explicit
// method tables because the full Miami class hierarchies are not recovered.

namespace glitch {
namespace scene {
class ISceneNode;

// Slot 18 (+72) of the scene node table receives the visibility flag.
struct SceneNodeMethods {
    void (*unknown[18])();
    void (*setVisible)(ISceneNode*, bool);
};

class ISceneNode {
public:
    const SceneNodeMethods* methods;
};
}

namespace collada {
class CSkinnedMeshSceneNode {
public:
    void setIsSkinningEnabled(bool enabled);
};
}
}

class Character;

// Slot 87 (+348) of the Miami character table; WCH calls
// positionInVehicle(true) here. Miami passes false and makes no further call.
struct CharacterMethods {
    void (*unknown[87])();
    void (*positionInVehicle)(Character*, bool);
};

class Character {
public:
    const CharacterMethods* methods;
};

class SceneNode;

// 72-byte Miami wheel record; only its address is used here.
struct VehicleWheel {
    unsigned char unobserved[72];
};

class Vehicle {
public:
    static float getSpawnInitialSpeed(int spawnType);
    VehicleWheel* getWheel(int index);
    SceneNode* getDoorDummy(int door) const;
    void reverse(float amount);
    int getUniqueId();
    void toggleInterior(bool visible);
    void enableSkinning(bool enabled);
    void accelerate(float amount);
    void brake(float amount);
    bool isDoorClosed(bool left) const;
    void turn(bool left, float amount);
    void initializeDriver();

private:
    unsigned char unobserved000[0x84];
    int wheelCount;                                     // +0x84
    VehicleWheel* wheels;                               // +0x88
    unsigned char unobserved08c[0x150 - 0x8c];
    SceneNode* leftDoorDummy;                           // +0x150
    SceneNode* rightDoorDummy;                          // +0x154
    unsigned char unobserved158[0x160 - 0x158];
    glitch::collada::CSkinnedMeshSceneNode* skinnedMesh; // +0x160
    glitch::scene::ISceneNode* interior;                // +0x164
    unsigned char unobserved168[0x174 - 0x168];
    bool turnLeft;                                      // +0x174
    unsigned char unobserved175[3];
    float turnAmount;                                   // +0x178
    unsigned char unobserved17c[4];
    unsigned int controlFlags;                          // +0x180
    unsigned char unobserved184[0x18c - 0x184];
    float accelerationAmount;                           // +0x18c
    float brakeAmount;                                  // +0x190
    unsigned char unobserved194[0x1cc - 0x194];
    int vehicleIndex;                                   // +0x1cc
    unsigned char unobserved1d0[0x280 - 0x1d0];
    Character* driver;                                  // +0x280
    unsigned char unobserved284[0x3f4 - 0x284];
    bool leftDoorClosed;                                // +0x3f4
    bool rightDoorClosed;                               // +0x3f5
};

// Control flag bits observed in accelerate/brake/turn: bit 0 accelerating,
// bit 1 braking, bit 2 turning. Bit 3 is cleared by both pedal setters.
const unsigned int TurningFlag = 4u;

int Vehicle::getUniqueId()
{
    return vehicleIndex - 12327;
}

void Vehicle::toggleInterior(bool visible)
{
    if (interior)
        interior->methods->setVisible(interior, visible);
}

// Miami always enables skinning; the argument is unused by retail.
void Vehicle::enableSkinning(bool)
{
    if (skinnedMesh)
        skinnedMesh->setIsSkinningEnabled(true);
}

void Vehicle::accelerate(float amount)
{
    accelerationAmount = amount;
    controlFlags |= 1u;
    controlFlags &= ~10u;
}

void Vehicle::brake(float amount)
{
    brakeAmount = amount;
    controlFlags |= 2u;
    controlFlags &= ~9u;
}

bool Vehicle::isDoorClosed(bool left) const
{
    return left ? leftDoorClosed : rightDoorClosed;
}

void Vehicle::turn(bool left, float amount)
{
    turnLeft = left;
    turnAmount = amount;
    controlFlags |= TurningFlag;
}

void Vehicle::initializeDriver()
{
    if (driver)
        driver->methods->positionInVehicle(driver, false);
}

void Vehicle::reverse(float amount)
{
    brakeAmount = amount;
    controlFlags |= 8u;
    controlFlags &= ~3u;
}

VehicleWheel* Vehicle::getWheel(int index)
{
    if (index < wheelCount)
        return &wheels[index];
    return 0;
}

SceneNode* Vehicle::getDoorDummy(int door) const
{
    SceneNode* dummy = 0;
    switch (door) {
    case 1:
        dummy = leftDoorDummy;
        break;
    case 2:
        dummy = rightDoorDummy;
        break;
    }
    return dummy;
}

float Vehicle::getSpawnInitialSpeed(int spawnType)
{
    return spawnType > 1 ? 20.0f : 8.0f;
}
